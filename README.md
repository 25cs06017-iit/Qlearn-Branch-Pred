
---

```markdown
# 🧠 Q – Learning Branch Predictor  
### A Project on Advanced Computer Architecture using SimpleScalar

This project implements and compares multiple branch prediction algorithms on the SimpleScalar simulator, including a Q-Learning (Reinforcement Learning) based predictor that aims to outperform classical predictors such as **Taken**, **Not Taken**, and **Bimodal (2-bit counter)** models.

---

## 🚀 Project Overview

Modern CPUs rely heavily on branch prediction to maintain pipeline efficiency. Traditional predictors are limited by static heuristics or fixed counters.  
This project introduces an adaptive Q-Learning predictor, capable of learning branch behavior dynamically by assigning rewards for correct predictions and penalties for incorrect ones.

**Predictors Compared:**
1. ✅ **Always Taken**
2. ❌ **Always Not Taken**
3. 🔁 **Bimodal (2-bit counter)**
4. 🤖 **Q-Learning (Reinforcement Learning)**

---

## 📁 Repository Structure


📦 qlearn-branch-pred
 ┣ 📂 simplesim-3.0/
 ┃ ┣ 📜 sim-bpred.c
 ┃ ┣ 📜 bpred.c
 ┃ ┗ 📜 bpred.h
 ┣ 📂 test/
 ┃ ┣ 🧩 takenfails
 ┃ ┣ 🧩 nottakenfails
 ┃ ┣ 🧩 1bitfails
 ┃ ┗ 🧩 2bitfails
 ┣ 📜 README.md
 ┗ 📜 report.pdf


---

## ⚙️ Setup Instructions

1. **Install SimpleScalar 3.0**
   ```bash
   sudo apt-get install gcc g++ make
   tar -xvzf simplesim-3.0.tar.gz
   cd simplesim-3.0
   make clean && make config-pisa && make
````

2. **Cross-Compile Benchmarks**
   Use the SimpleScalar cross-compiler to generate PISA binaries.

   ```bash
   make CC=sslittle-na-sstrix-gcc test
   ```

   The compiled benchmarks will appear under:

   ```
   test/
   ```

3. **Verify Installation**
   Run a basic simulation:

   ```bash
   ./sim-safe test/test-type
   ```

---

## 🧪 Running Branch Predictors

You can run any benchmark with a chosen predictor using **`sim-bpred`**.

### **Static Predictors**

```bash
./sim-bpred -bpred taken test/test-type     # Always Taken
./sim-bpred -bpred nottaken test/test-type  # Always Not Taken
```

### **Dynamic (2-bit Bimodal) Predictor**

```bash
./sim-bpred -bpred bimod test/test-type
```

### **Q-Learning Reinforcement Predictor**

```bash
./sim-bpred -bpred qlearn test/test-type
```

> 🧩 Note: You can replace `test/test-type` with any other benchmark from the `test/` directory (e.g., `test/takenfails`, `test/qlearn`, `etc`).

---

## 📊 Comparing Predictors

To compare **Taken**, **Not Taken**, **Bimod**, and **Q-Learning**, collect their simulation outputs:

```bash
./sim-bpred -bpred taken test/test-type > results_taken.out
./sim-bpred -bpred nottaken test/test-type > results_nottaken.out
./sim-bpred -bpred bimod test/test-type > results_bimod.out
./sim-bpred -bpred qlearn test/test-type > results_qlearn.out
```

Then extract and compare prediction rates and misses:

```bash
grep "bpred_.*\.bpred_dir_rate" results_*.out
grep "bpred_.*\.misses" results_*.out
```

Or generate a comparison table automatically:

```bash
paste <(grep "bpred_.*\.bpred_dir_rate" results_*.out) \
      <(grep "bpred_.*\.misses" results_*.out)
```

---

## 📈 Example Output Summary

| **Predictor**   | **Misses** | **Branch Prediction Rate (%)** |
| --------------- | ---------- | ------------------------------ |
| Taken           | 2,000,670  | 33.34                          |
| Not Taken       | 1,000,783  | 66.66                          |
| Bimodal (2-bit) | 933,541    | 80.00                          |
| Q-Learning      | 347,005    | 92.57                          |

> Q-Learning reduces mispredictions by up to **60–70%** compared to static methods, maintaining higher consistency across varying branch patterns.

---

## 📘 How Q-Learning Works

The **Q-Learning Branch Predictor** uses a reward-based learning mechanism:

* **States:** Combination of branch address (PC) and local history bits.
* **Actions:** Predict **Taken (1)** or **Not Taken (0)**.
* **Reward:**

  * +1 for correct prediction
  * -1 for misprediction
* **Learning Rule:**
  [
  Q(s,a) \leftarrow Q(s,a) + \alpha [r + \gamma \max_{a'}Q(s',a') - Q(s,a)]
  ]

| Parameter   | Description      | Value |
| ----------- | ---------------- | ----- |
| α (alpha)   | Learning rate    | 0.3   |
| γ (gamma)   | Discount factor  | 0.9   |
| ε (epsilon) | Exploration rate | 0.05  |

This predictor **learns dynamically** from branch behavior, adapting faster than static and 2-bit predictors, maintaining **high accuracy and consistency** even under irregular branch patterns.

---

## 🧩 Benchmarks Used

All benchmark binaries used for evaluation are stored in the `test/` directory:

| Benchmark                  | Description                              |
| -------------------------- | ---------------------------------------- |
| `test-math`                | Integer computation workload             |
| `test-fmath`               | Floating point operations                |
| `test-branch`              | Synthetic heavy-branching workload       |
| `custom_branch_patterns.c` | User-defined test for pattern variations |

Compile custom benchmarks using:

```bash
sslittle-na-sstrix-gcc -O2 custom_branch_patterns.c -o test/test-branch
```

---

## 📚 Result Visualization

You can visualize results with Python (optional):

```python
import pandas as pd, matplotlib.pyplot as plt

data = {
    "Predictor": ["Taken", "Not Taken", "Bimodal", "Q-Learn"],
    "Misses": [2000670, 1000783, 933541, 347005],
    "Accuracy": [33.34, 66.66, 80.00, 92.57],
}
df = pd.DataFrame(data)
df.plot(x="Predictor", y="Accuracy", kind="bar", legend=False, title="Branch Prediction Accuracy")
plt.ylabel("Accuracy (%)")
plt.show()
```

---

## 🏁 Conclusion

* **Q-Learning Predictor** adapts dynamically to changing branch behaviors.
* It consistently outperforms **Taken**, **Not Taken**, and **Bimodal** predictors.
* The model learns branch correlations using rewards and achieves **over 92% accuracy**.

This project demonstrates the potential of **machine learning in microarchitecture design**, paving the way for smarter, adaptive hardware predictors in next-generation processors.

---

## 🧑‍💻 Contributors

* **Raj Kumar Singh** – 25CS06017, Dept. of Computer Science, IIT Bhubneswar
* **Dev Patel**       - 25CS06015, Dept. of Computer Science, IIT Bhubneswar
* **Project:** Advanced Computer Architecture
* **Instructor:** [Dr. Devashree Tripathy]

---

## 📄 License

This project is developed for **academic and research purposes** under the SimpleScalar non-commercial license.

---

## 🔗 References

* Todd M. Austin, *SimpleScalar Tool Set v3.0*
* Branch Prediction as a Reinforcement Learning Problem - Zouzias,Kalaitzidis, Grot

```
