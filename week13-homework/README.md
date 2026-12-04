
# 第13週：使用 AI 與 minilib 學習 Lean 數學證明（Issue #21）

## 一、基本資料

- 課程：現代軟體工程
- 姓名：禚鎮龍
- 學號：111410567
- 週次：第13週
- 開發工具：Visual Studio Code
- 學習語言：Lean 4
- AI 輔助工具：ChatGPT

## 二、學習目標

本次作業透過 AI 輔助學習，認識 Lean 數學證明語言，並以老師提供的 minilib 作為學習方向。

主要學習目標：

- 認識 Lean 的基本功能。
- 了解 minilib 的用途。
- 理解命題邏輯與數學證明。
- 學習 Lean 的基本證明語法。
- 理解數學歸納法的證明過程。
- 了解形式化證明與一般程式設計的差異。

## 三、什麼是 Lean？

Lean 是一種程式語言，也是一套形式化數學定理證明工具。

一般程式語言主要用於資料處理、計算及功能開發，而 Lean 可以將數學命題轉換為形式化的證明程式碼，並透過電腦檢查證明是否符合邏輯。

例如：

```lean
example : 1 + 1 = 2 := by
  rfl
```

這段程式碼表示證明 1 + 1 = 2，並使用 rfl 完成證明。

## 四、什麼是 minilib？

minilib 是一套小型的 Lean 數學函式庫，提供數學定義、定理及證明範例，適合用於學習形式化數學證明。

本次作業以 minilib 的學習方向為參考，透過 AI 設計 Lean 4 入門範例，從命題邏輯逐步延伸至自然數運算及數學歸納法。

## 五、基本邏輯符號

| 符號 | 中文意思 | 數位邏輯對照 |
|---|---|---|
| ∧ | 且 | AND |
| ∨ | 或 | OR |
| ¬ | 否定 | NOT |
| → | 蘊涵 | 若 A 則 B |
| ↔ | 若且唯若 | 邏輯等價 |
| ∀ | 對所有 | 全稱量詞 |
| ∃ | 存在 | 存在量詞 |

## 六、專案檔案結構

    week13-lean-proof/
    ├── 01_logic.lean
    ├── 02_math.lean
    └── README.md

## 七、命題邏輯證明

### 7.1 AND 交換律

```lean
theorem and_comm_example (A B : Prop) :
    A ∧ B → B ∧ A := by
  intro h
  exact ⟨h.right, h.left⟩
```

證明目標：

(A ∧ B) → (B ∧ A)

如果 A 和 B 同時成立，那麼交換順序後，B 和 A 也同時成立。

證明過程：

1. 使用 intro h 引入假設 A ∧ B。
2. 使用 h.left 取得 A 的證明。
3. 使用 h.right 取得 B 的證明。
4. 將兩個證明交換順序並重新組合。
5. 使用 exact 完成證明。

這個證明與數位邏輯中的交換律 AB = BA 概念相近。

### 7.2 OR 交換律

```lean
theorem or_comm_example (A B : Prop) :
    A ∨ B → B ∨ A := by
  intro h
  cases h with
  | inl ha => exact Or.inr ha
  | inr hb => exact Or.inl hb
```

證明目標：

(A ∨ B) → (B ∨ A)

使用 cases 將證明分成兩種情況：

- 如果 A 成立，則 B ∨ A 的右側成立。
- 如果 B 成立，則 B ∨ A 的左側成立。

無論哪一種情況，都能證明 B ∨ A。

這個證明與數位邏輯中的 A + B = B + A 概念相近。

### 7.3 AND 與 OR 證明比較

| 比較項目 | AND | OR |
|---|---|---|
| 成立條件 | 兩個命題都成立 | 至少一個命題成立 |
| 證明方式 | 取出並重新組合 | 分情況證明 |
| 主要語法 | exact | cases |
| 數位邏輯對照 | AB = BA | A+B = B+A |

## 八、自然數數學證明

### 8.1 加法交換律

```lean
theorem add_comm_example (a b : Nat) :
    a + b = b + a := by
  exact Nat.add_comm a b
```

數學公式：

a + b = b + a

例如：

3 + 5 = 5 + 3

此證明使用 Lean 已有的 Nat.add_comm 定理，證明自然數加法交換順序後，結果不會改變。

### 8.2 加法結合律

```lean
theorem add_assoc_example (a b c : Nat) :
    (a + b) + c = a + (b + c) := by
  exact Nat.add_assoc a b c
```

數學公式：

(a + b) + c = a + (b + c)

例如：

(2 + 3) + 4 = 2 + (3 + 4)

此證明使用 Nat.add_assoc 定理，說明改變加法的結合順序，不會影響計算結果。

### 8.3 加法單位元素

```lean
theorem add_zero_example (a : Nat) :
    a + 0 = a := by
  rfl
```

數學公式：

a + 0 = a

任何自然數加上 0，結果都等於原本的數字。

此證明使用 rfl，根據自然數加法的定義完成證明。

## 九、數學歸納法

### 9.1 Lean 證明程式碼

```lean
theorem zero_add_induction (n : Nat) :
    0 + n = n := by
  induction n with
  | zero =>
    rfl
  | succ n ih =>
    calc
      0 + Nat.succ n = Nat.succ (0 + n) := rfl
      _ = Nat.succ n := by rw [ih]
```

### 9.2 證明目標

證明對所有自然數 n：

0 + n = n

### 9.3 基礎情況

當 n = 0 時：

0 + 0 = 0

使用 rfl 完成證明。

### 9.4 歸納假設

假設當 n = k 時成立：

0 + k = k

### 9.5 歸納步驟

證明下一個自然數 k + 1 也成立：

0 + (k + 1)

= (0 + k) + 1

= k + 1

因此，透過數學歸納法，可以證明此公式對所有自然數成立。

### 9.6 歸納法流程

```mermaid
flowchart TD
    A[設定證明目標] --> B[數學歸納法]
    B --> C[基礎情況 n = 0]
    B --> D[歸納假設]
    D --> E[證明下一個自然數]
    C --> F[完成證明]
    E --> F
```

## 十、Lean 常用語法整理

| 語法 | 功能 |
|---|---|
| theorem | 宣告數學定理 |
| example | 建立證明範例 |
| Prop | 命題型別 |
| Nat | 自然數型別 |
| by | 開始 tactic 證明 |
| intro | 引入假設 |
| exact | 提供符合目標的證明 |
| cases | 分情況證明 |
| rfl | 證明定義上相等的內容 |
| induction | 數學歸納法 |
| calc | 逐步推導等式 |
| rw | 使用等式改寫 |
| Nat.succ | 取得下一個自然數 |

## 十一、一般程式設計與 Lean 的差異

| 比較項目 | 一般程式語言 | Lean 數學證明 |
|---|---|---|
| 主要目的 | 執行功能與計算 | 建立及驗證形式化證明 |
| 輸入 | 資料與參數 | 數學命題及假設 |
| 處理方式 | 演算法 | 邏輯推導 |
| 結果 | 計算結果或功能 | 符合命題的證明 |
| 驗證方式 | 程式測試 | 型別與證明檢查 |

Lean 也可以用於一般函數式程式設計，但本次作業主要學習其數學證明功能。

## 十二、AI 輔助學習過程

本次作業使用 ChatGPT 協助理解 Lean 的基本概念及證明方式。

學習流程：

1. 認識 Lean 與 minilib。
2. 理解基本命題邏輯符號。
3. 學習 AND 交換律。
4. 學習 OR 交換律。
5. 學習自然數加法交換律。
6. 學習自然數加法結合律。
7. 學習加法單位元素。
8. 學習數學歸納法。
9. 整理程式碼及證明原理。
10. 撰寫 README 學習紀錄。

## 十三、學習成果與驗證狀態

| 學習項目 | 完成狀態 |
|---|---|
| Lean 基本概念 | 完成 |
| minilib 基本認識 | 完成 |
| AND 交換律 | 已整理證明 |
| OR 交換律 | 已整理證明 |
| 加法交換律 | 已整理證明 |
| 加法結合律 | 已整理證明 |
| 加法單位元素 | 已整理證明 |
| 數學歸納法 | 已整理證明 |
| Lean 編譯驗證 | 尚未執行 |
| README 學習紀錄 | 完成 |

本次作業以閱讀及理解數學證明為主要目標。

程式碼為 AI 輔助設計的 Lean 4 入門範例，並非直接複製 minilib 原始碼。目前尚未安裝 Lean 或進行實際編譯驗證。

## 十四、學習心得

透過這次作業，我了解到 Lean 與一般程式語言不同，不僅可以進行程式設計，也可以用來表示及驗證數學證明。

在學習 AND 與 OR 交換律時，我發現 Lean 的命題邏輯與之前數位邏輯課程所學的布林代數有許多相似之處，因此能夠透過原本的知識理解新的證明方式。

在自然數加法證明中，我了解到 Lean 可以引用已經建立的定理，避免重複證明相同的數學性質。

數學歸納法則讓我理解如何從基礎情況開始，利用歸納假設證明下一個自然數，進而建立適用於所有自然數的證明。

透過 AI 的逐步解釋，我能夠了解每一行 Lean 程式碼的用途，而不只是複製程式碼。

未來如果繼續學習 Lean，希望能夠實際使用 Lean 編譯器驗證證明，並進一步閱讀 minilib 的原始碼。

## 十五、參考資源

- [Lean 官方網站](https://lean-lang.org/)
- [Lean minilib GitHub](https://github.com/ccc-lean/lean-minilib/)
- [minilib 邏輯教學書](https://ccc-lean.github.io/lean-minilib-books/book/html/Logic.html)
- [Lean 安裝教學](https://lean-lang.org/install/manual/)
- [ChatGPT](https://chatgpt.com/)

## 十六、結論

本次作業透過 AI 輔助學習，完成六個 Lean 數學證明範例的整理，包含命題邏輯、自然數加法及數學歸納法。

透過這些範例，我理解了 Lean 如何將數學命題轉換為形式化證明，以及如何利用假設、既有定理、分情況證明與歸納法建立證明。

本次學習也讓我進一步認識數學、邏輯與軟體工程之間的關聯。
