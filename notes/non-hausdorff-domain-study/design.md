# Non-Hausdorff Topology and Domain Theory: Study Design and Research Note

This is the original 23-property design. The [quasi-Polish extension](quasi-polish.md)
describes the classification with all 27 properties.

Recorded 8 December 2026. This note designs a focused-category classification study (and prospective WIP monograph) on the non-Hausdorff topological spaces arising in computer science, logic, and algebraic geometry: domain theory, Stone/Priestley/locale duality, Kripke frames, digital topology, and Zariski spectra.

Following repository conventions, claims checked directly against this repository or proved inline are marked **verified**; Mathlib module/declaration details not yet compiled in this worktree and unformalised literature constructions are marked **expected (to verify)**.

---

## 1. Motivation and Ambient Category

In Volume 1 (*Separation, Connectedness, and Covering*), the classical closed-set separation ladder ($T_3$–$T_6$) largely collapses below $T_2$: under $T_0$, regularity already forces $T_1$. By contrast, computer science and logic live in an intrinsically **asymmetric** topological world governed by the **specialisation preorder**
$$x \le_\tau y \;\iff\; x \in \overline{\{y\}} \;\iff\; \forall U \text{ open},\; x \in U \Rightarrow y \in U.$$

### Ambient hypothesis: `ambient: [t0]`

We take **$T_0$ (Kolmogorov)** as the ambient category:

1. Under $T_0$, $\le_\tau$ is a genuine **partial order** (information refinement in domain theory, entailment in logic, prime-ideal inclusion in $\operatorname{Spec}(R)$), so every order-theoretic and domain-theoretic property in this study is a **100% purely topological invariant** of $(X, \tau)$.
2. Non-$T_0$ spaces reduce to their $T_0$ Kolmogorov quotients without changing their open-set lattice $\mathcal{O}(X)$, compactness, or quasi-sobriety; imposing ambient $T_0$ eliminates indiscrete-blowup noise cleanly.
3. Keeping `t1` and `t2` as **coordinates inside the study** (rather than setting $\neg T_2$ as ambient) allows classical landmarks — Stone spaces, compact Hausdorff spaces, discrete spaces — to sit inside the same classification and keeps the ambient class closed under products, sums, subspaces, and point extensions.

Note on empty spaces: the empty space $\emptyset$ vacuously satisfies all 23 properties, matching the one-point space `{*}`, so allowing or excluding $\emptyset$ does not change the realisable truth-assignment set.

---

## 2. The 23 Study Properties

### Summary Table

| # | Property ID | Block | Status in `content/properties/` | Mathlib / Lean status |
| -: | --- | --- | --- | --- |
| 0 | `t0` *(ambient)* | Ambient | **existing** (`T0Space X`) | verified in `Mathlib.Topology.Separation.Basic` |
| 1 | `t-d` | 1. Separation & Sobriety | **new** | custom predicate (`TopologyByExample.TDSpace X`) |
| 2 | `t1` | 1. Separation & Sobriety | **existing** (`T1Space X`) | verified in Mathlib |
| 3 | `kc-space` | 1. Separation & Sobriety | **existing** (`TopologyByExample.KCSpace X`) | verified in repo |
| 4 | `t2` | 1. Separation & Sobriety | **existing** (`T2Space X`) | verified in Mathlib |
| 5 | `d-space` | 1. Separation & Sobriety | **new** | custom predicate (`TopologyByExample.DSpace X`) |
| 6 | `well-filtered` | 1. Separation & Sobriety | **new** | custom predicate (`TopologyByExample.WellFilteredSpace X`) |
| 7 | `sober` | 1. Separation & Sobriety | **new** | `QuasiSober X ∧ T0Space X` (expected in `Mathlib.Topology.Sober`; verify) |
| 8 | `alexandrov` | 2. Order & Domain | **existing** (`AlexandrovDiscrete X`) | verified in `Mathlib.Topology.AlexandrovDiscrete` |
| 9 | `scott` | 2. Order & Domain | **new** | `Topology.IsScott X` via `specializationOrder` (expected; verify) |
| 10 | `b-space` | 2. Order & Domain | **new** | custom predicate (`TopologyByExample.BSpace X`) |
| 11 | `c-space` | 2. Order & Domain | **new** | custom predicate (`TopologyByExample.CSpace X`) |
| 12 | `core-compact` | 2. Order & Domain | **new** | custom predicate (`TopologyByExample.CoreCompactSpace X`) |
| 13 | `compact` | 3. Compactness & Duality | **existing** (`CompactSpace X`) | verified in Mathlib |
| 14 | `locally-compact` | 3. Compactness & Duality | **existing** (`LocallyCompactSpace X`) | verified in Mathlib & repo (neighbourhood base of compacts) |
| 15 | `compact-open-basis` | 3. Compactness & Duality | **new** | custom predicate (`TopologyByExample.HasCompactOpenBasis X`) |
| 16 | `coherent` | 3. Compactness & Duality | **new** | custom predicate (`TopologyByExample.CoherentSpace X`) |
| 17 | `noetherian` | 3. Compactness & Duality | **new** | `TopologicalSpace.NoetherianSpace X` (**verified** in `Prelude.lean` & `MathlibCheck.lean`) |
| 18 | `zero-dimensional` | 3. Compactness & Duality | **existing** (`ZeroDimensionalSpace X`) | verified in repo |
| 19 | `finite` | 4. Size, Countability & Baire | **existing** (`Finite X`) | verified in Mathlib |
| 20 | `countable` | 4. Size, Countability & Baire | **existing** (`Countable X`) | verified in Mathlib |
| 21 | `first-countable` | 4. Size, Countability & Baire | **existing** (`FirstCountableTopology X`) | verified in Mathlib |
| 22 | `second-countable` | 4. Size, Countability & Baire | **existing** (`SecondCountableTopology X`) | verified in Mathlib |
| 23 | `baire` | 4. Size, Countability & Baire | **existing** (`BaireSpace X`) | verified in `Prelude.lean` & `MathlibCheck.lean` |

**Counts:** 12 study properties + ambient `t0` already exist in `content/properties/`; **11 new properties** are required.

### Exact Definitions, Conventions, and Lean Predicate Sketches for the 11 New Properties

All 11 definitions follow Goubault-Larrecq (*Non-Hausdorff Topology and Domain Theory*, 2013), Gierz–Hofmann–Keimel–Lawson–Mislove–Scott (*Continuous Lattices and Domains*, 2003), Erné (*The ABC of Order and Topology*, 1991), and Johnstone (*Stone Spaces*, 1982).

Let $x \le_\tau y$ denote the specialisation preorder (`x ⤳ y` / `y ⤳ x` — **verify exact orientation of `Specializes` in pinned Mathlib** before writing Lean; note Mathlib defines `x ⤳ y ↔ nhds x ≤ nhds y`, i.e., every open neighbourhood of $y$ contains $x$, which is the **reverse** of $x \le_\tau y \iff x \in \overline{\{y\}}$! Specifically, in Mathlib `x ⤳ y ↔ y ∈ closure {x}`, so $x \le_\tau y$ corresponds to `y ⤳ x`, and the principal upper set $\uparrow y = \{z : y \le_\tau z\}$ is `{z | z ⤳ y} = ⋂₀ {U | IsOpen U ∧ y ∈ U}`, the **saturation** of $\{y\}$!). Writing saturation directly in terms of open sets avoids any sign confusion:

```lean
/-- Saturation of a set `S`: the intersection of all open sets containing `S`
(equivalently, the upward closure `↑S` under the specialisation preorder `x ≤_τ y ↔ x ∈ closure {y}`). -/
def saturation (S : Set X) : Set X := ⋂₀ {U : Set X | IsOpen U ∧ S ⊆ U}

/-- A subset is saturated iff it equals the intersection of all open sets containing it. -/
def IsSaturated (S : Set X) : Prop := saturation S = S

/-- The specialisation preorder `x ≤_τ y ↔ x ∈ closure {y}` (equivalently `∀ U, IsOpen U → x ∈ U → y ∈ U`). -/
def SpecLE (x y : X) : Prop := x ∈ closure ({y} : Set X)
```

*(Note: verify against `Mathlib.Topology.Specialization` whether `specializationPreorder` already uses `SpecLE` or its dual before defining helpers.)*

1. **`t-d` ($T_D$):** Every singleton $\{x\}$ is locally closed (the intersection of an open set and a closed set; equivalently $\overline{\{x\}} \setminus \{x\}$ is closed).
   ```lean
   def TDSpace (X : Type*) [TopologicalSpace X] : Prop :=
     ∀ x : X, IsLocallyClosed ({x} : Set X)
   ```
   *Conventions:* Universal (Aull–Thron 1962). Implies $T_0$.

2. **`d-space` ($d$-space / monotone convergence space):** $X$ is $T_0$ and every nonempty directed subset $D \subseteq X$ (with respect to $\le_\tau$) has a least upper bound $s = \bigvee D$ in $(X, \le_\tau)$ such that every open neighbourhood of $s$ meets $D$ (equivalently, $D$ converges to $s$ as a net).
   ```lean
   def DSpace (X : Type*) [TopologicalSpace X] : Prop :=
     T0Space X ∧ ∀ D : Set X, D.Nonempty → DirectedOn SpecLE D →
       ∃ s : X, IsLUB (α := ...) D s ∧ ∀ U : Set X, IsOpen U → s ∈ U → (D ∩ U).Nonempty
   ```
   *Conventions:* Matches Wyler (1981), Gierz et al. O-2.6, Goubault-Larrecq Def. 8.2.21.

3. **`well-filtered`:** For every nonempty filtered (downward-directed under $\subseteq$) family $\mathcal{K}$ of compact saturated subsets of $X$ and every open set $U \subseteq X$ with $\bigcap \mathcal{K} \subseteq U$, there exists $K \in \mathcal{K}$ with $K \subseteq U$.
   ```lean
   def WellFilteredSpace (X : Type*) [TopologicalSpace X] : Prop :=
     ∀ (𝒦 : Set (Set X)), 𝒦.Nonempty → DirectedOn (· ⊇ ·) 𝒦 →
       (∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K) →
       ∀ U : Set X, IsOpen U → ⋂₀ 𝒦 ⊆ U → ∃ K ∈ 𝒦, K ⊆ U
   ```
   *Conventions:* General filtered families (not merely countable chains), standard in Gierz et al. II-1.21, Goubault-Larrecq Def. 8.3.5, and Xi–Lawson (2017).

4. **`sober`:** Every nonempty irreducible closed subset of $X$ is the closure of a unique point (`QuasiSober X ∧ T0Space X`).
   *Conventions:* Universal; matches π-Base `P000051` and Mathlib `QuasiSober` + `T0Space`.

5. **`scott` (has the Scott topology):** The topology of $X$ equals the Scott topology of its own specialisation preorder $(X, \le_\tau)$: a subset $U \subseteq X$ is open iff $U$ is upward-closed in $\le_\tau$ and for every nonempty directed set $D \subseteq X$ that has a least upper bound $s \in U$, $D \cap U \ne \emptyset$.
   *Conventions:* **Unbundled** from dcpo completeness (matches Mathlib `Topology.IsScott` and Gierz et al. II-1.3). Note in the property's Conventions section that some domain-theory texts informally call a dcpo with its Scott topology a "Scott space" (which is `scott ∧ d-space` here).

6. **`b-space` ($B$-space / locally finitary space):** The open principal upper sets $\{\uparrow y : \text{IsOpen } (\uparrow y)\}$ form a basis for the topology of $X$.
   ```lean
   def BSpace (X : Type*) [TopologicalSpace X] : Prop :=
     ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ y ∈ U, IsOpen (saturation {y}) ∧ x ∈ saturation {y}
   ```
   *Conventions:* Erné (1991). Under `d-space` (or `sober`), coincides with **algebraic domains** in the Scott topology.

7. **`c-space` ($C$-space / locally supercompact space / $\alpha$-space):** For every open set $U \subseteq X$ and $x \in U$, there exists $y \in U$ such that $x \in \operatorname{int}(\uparrow y)$.
   ```lean
   def CSpace (X : Type*) [TopologicalSpace X] : Prop :=
     ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ y ∈ U, x ∈ interior (saturation {y})
   ```
   *Conventions:* Erné (1991). Under `d-space` (or `sober`), coincides with **continuous domains** in the Scott topology.

8. **`core-compact`:** The lattice of open sets $\mathcal{O}(X)$ is a continuous lattice: for every open set $U$ and $x \in U$, there exists an open set $V \ni x$ with $V \ll U$ (meaning every open cover of $U$ has a finite subcover of $V$).
   ```lean
   def WayBelowOpen (V U : Set X) : Prop :=
     V ⊆ U ∧ ∀ 𝒰 : Set (Set X), (∀ W ∈ 𝒰, IsOpen W) → U ⊆ ⋃₀ 𝒰 →
       ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ V ⊆ ⋃₀ ℱ

   def CoreCompactSpace (X : Type*) [TopologicalSpace X] : Prop :=
     ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ WayBelowOpen V U
   ```
   *Conventions:* Standard (Hofmann–Lawson 1978, Goubault-Larrecq Def. 5.2.3). Characterises exponentiable objects in $\mathbf{Top}$.

9. **`compact-open-basis` (has a basis of compact open sets):** For every open $U$ and $x \in U$, there exists a compact open set $K$ with $x \in K \subseteq U$.
   ```lean
   def HasCompactOpenBasis (X : Type*) [TopologicalSpace X] : Prop :=
     ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ K : Set X, IsOpen K ∧ IsCompact K ∧ x ∈ K ∧ K ⊆ U
   ```
   *Conventions:* Kept distinct from `zero-dimensional` (basis of clopen sets); under `kc-space` (or `t2`), `compact-open-basis` implies `zero-dimensional`.

10. **`coherent`:** The intersection of any **two** compact saturated subsets of $X$ is compact.
    ```lean
    def CoherentSpace (X : Type*) [TopologicalSpace X] : Prop :=
      ∀ K₁ K₂ : Set X, IsCompact K₁ → IsSaturated K₁ →
        IsCompact K₂ → IsSaturated K₂ → IsCompact (K₁ ∩ K₂)
    ```
    *Conventions:* Goubault-Larrecq Def. 5.2.21. **Terminology note to include in `content/properties/coherent.md`:** some algebraic-geometry sources and π-Base use *"coherent space"* as a synonym for *"spectral space"* (`compact ∧ compact-open-basis ∧ coherent ∧ sober`); here `coherent` is the atomic intersection property, decoupling it cleanly from `compact` and `sober`.

11. **`noetherian`:** Every open subset of $X$ is compact (equivalently, ACC on open sets / DCC on closed sets; `TopologicalSpace.NoetherianSpace X` in Mathlib).
    *Conventions:* Standard (Bourbaki, Hartshorne, Mathlib, Goubault-Larrecq Def. 9.7.1).

---

### Landmark Classes as Exact Conjunctions

| Landmark Class | Exact Conjunction in the 23 Properties |
| --- | --- |
| **Continuous domain** (continuous dcpo, Scott topology) | `c-space ∧ d-space` ($\iff$ `c-space ∧ sober`) |
| **Algebraic domain** (algebraic dcpo, Scott topology) | `b-space ∧ d-space` ($\iff$ `b-space ∧ sober`) |
| **$\omega$-continuous / $\omega$-algebraic domain** | Above $\land$ `second-countable` |
| **Stably compact space** | `compact ∧ locally-compact ∧ coherent ∧ sober` |
| **Spectral space** ($\operatorname{Spec}(R)$, distributive-lattice / Priestley duality) | `compact ∧ compact-open-basis ∧ coherent ∧ sober` |
| **Noetherian spectral space** ($\operatorname{Spec}(R)$ for Noetherian $R$) | `noetherian ∧ sober` |
| **Stone space** (Boolean algebra / classical logic duality) | `compact ∧ compact-open-basis ∧ coherent ∧ sober ∧ t1` ($\iff$ `compact ∧ t2 ∧ zero-dimensional`) |
| **Kripke poset / Alexandrov $T_0$ space** | `alexandrov` ($\iff$ `t-d ∧ c-space`) |
| **Finite $T_0$ space** | `finite` ($\iff$ `alexandrov ∧ noetherian ∧ d-space`) |
| **Exponentiable space in $\mathbf{Top}$** | `core-compact` |

---

## 3. Verified First-Pass Implication Core and SAT Projection

### Verified ZFC Implication Clauses (under ambient $T_0$)

Every clause below has a complete elementary ZFC proof (or standard published proof noted explicitly):

1. **Separation & sobriety ladders:**
   - `t2 → kc-space`, `t2 → sober`
   - `kc-space → t1`, `kc-space → well-filtered`, `kc-space → coherent`
   - `t1 → t-d`, `t1 → d-space`
   - `sober → well-filtered`, `well-filtered → d-space`
   - `zero-dimensional → t2` (under ambient $T_0$)
2. **Order & local-compactness ladder:**
   - `alexandrov → b-space`, `alexandrov → t-d`, `alexandrov → first-countable`
   - `b-space → c-space`, `b-space → compact-open-basis`
   - `c-space → locally-compact` (principal upper sets $\uparrow y$ are supercompact)
   - `compact-open-basis → locally-compact`
   - `locally-compact → core-compact`
3. **Domain-theory & sobriety collapse theorems:**
   - `well-filtered ∧ core-compact → sober ∧ locally-compact` *(Xi–Lawson 2017 / Lawson–Wu–Xi 2020; elementary proof for `well-filtered ∧ locally-compact → sober`, and Hofmann–Lawson 1978 for `sober ∧ core-compact → locally-compact`)*
   - `c-space ∧ d-space → sober ∧ scott` *(characterisation of continuous dcpos)*
   - `t-d ∧ c-space → alexandrov` *(hence `alexandrov ↔ t-d ∧ c-space` under $T_0$!)*
   - `t-d ∧ scott → alexandrov`
   - `t1 ∧ alexandrov → t2 ∧ zero-dimensional ∧ scott ∧ sober ∧ baire` *(discrete collapse)*
   - `t1 ∧ compact ∧ alexandrov → finite` *(compact discrete = finite)*
4. **Compactness, Stone/Hausdorff, and Noetherian collapse:**
   - `t1 ∧ well-filtered ∧ coherent ∧ locally-compact → t2` *(generalises Stone = spectral + $T_1$ and compact Hausdorff = stably compact + $T_1$)*
   - `kc-space ∧ compact-open-basis → zero-dimensional`
   - `zero-dimensional ∧ locally-compact → compact-open-basis`
   - `compact ∧ t2 → locally-compact`
   - `noetherian → compact ∧ coherent ∧ compact-open-basis ∧ locally-compact`
   - `noetherian ∧ c-space → b-space` *(finite minimal-element subcover of $U = \bigcup_{y \in U} \operatorname{int}(\uparrow y)$)*
   - `noetherian ∧ kc-space → finite` *(every subset compact hence closed, discrete + compact)*
   - `noetherian ∧ alexandrov ∧ d-space → finite` *(Ramsey: wqo + ACC $\implies$ finite; hence `finite ↔ alexandrov ∧ noetherian ∧ d-space`)*
5. **Baire and countability theorems:**
   - `locally-compact ∧ sober → baire` *(standard Baire category theorem for locally compact sober spaces)*
   - `finite → countable ∧ alexandrov ∧ noetherian ∧ sober ∧ second-countable ∧ scott`
   - `second-countable → first-countable`
   - `countable ∧ first-countable → second-countable`
   - `countable ∧ c-space → second-countable` *(via the countable basis $\{\operatorname{int}(\uparrow y) : y \in X\}$)*
   - `alexandrov ∧ second-countable → countable` *(each $\uparrow x$ must appear in the countable basis; injective by $T_0$)*
   - `noetherian ∧ second-countable → countable` *(every open is a finite union of basic opens, so $|\mathcal{O}(X)| \le \aleph_0$, and $x \mapsto X \setminus \overline{\{x\}}$ injects $X \hookrightarrow \mathcal{O}(X)$)*
   - `countable ∧ locally-compact ∧ t2 → second-countable ∧ zero-dimensional` *(countable union of open countable compact Hausdorff subspaces)*
   - `countable ∧ t1 ∧ noetherian ∧ baire → finite` *(dense set of isolated points is open, hence compact discrete = finite, hence closed = $X$)*

### Initial SAT Projection Results (Verified by Exact Enumeration)

With only the 30+ verified ZFC clauses above, the exact SAT projection over all 23 properties is **2,027 candidate rows**.

#### Strata Breakdown of the 2,027 Candidates

| Stratum | SAT candidates |
| --- | ---: |
| `finite = True` | 2 |
| `t2 = True` | 37 |
| `t1 = True, t2 = False` | 306 |
| `t-d = True, t1 = False` | 509 |
| `t-d = False` | 1,175 |
| `alexandrov = True` | 52 |
| `b-space = True, alexandrov = False` | 95 |
| `c-space = True, b-space = False` | 160 |
| `locally-compact = True, c-space = False` | 780 |
| `core-compact = True, locally-compact = False` | 280 |
| `core-compact = False` | 660 |
| `sober = True` | 429 |
| `well-filtered = True, sober = False` | 180 |
| `d-space = True, well-filtered = False` | 670 |
| `d-space = False` | 748 |
| **Continuous domains** (`c-space ∧ sober`) | 63 |
| **Algebraic domains** (`b-space ∧ sober`) | 31 |
| **Stably compact** (`compact ∧ locally-compact ∧ coherent ∧ sober`) | 68 |
| **Spectral** (`compact ∧ compact-open-basis ∧ coherent ∧ sober`) | 46 |
| **Noetherian** | 91 |

#### High-Leverage Frontier Implication Questions to Audit Next

Several large strata above are prime targets for further ZFC obstructions that could shrink the 2,027 bound substantially:

1. **`core-compact ∧ ¬locally-compact` (280 rows):** Can a core-compact non-locally-compact space be `second-countable`, `countable`, `first-countable`, `t1`, `t-d`, `coherent`, or `baire`? (Hofmann–Lawson's original construction is uncountable and non-sober; check whether `core-compact ∧ countable → locally-compact`, or `core-compact ∧ t1 ∧ second-countable → locally-compact`, or `core-compact ∧ baire` interacts with sobriety!)
2. **`well-filtered ∧ ¬sober` (180 rows):** Already forces `¬core-compact`. Check whether `well-filtered ∧ countable → sober` or `well-filtered ∧ second-countable → sober` or `well-filtered ∧ first-countable` has obstructions (note: Jia–Jung–Li 2016 / Kou / Xi–Lawson literature; remember cocountable $\omega_1$ is `well-filtered ∧ ¬sober ∧ kc-space ∧ uncountable`).
3. **`countable ∧ sober ∧ ¬t2` and `countable ∧ compact ∧ sober`:** Check interactions with `first-countable`, `second-countable`, `baire`, and `scott`. (Note: $\mathbb{Q}^*$ is `countable ∧ compact ∧ kc-space ∧ sober ∧ ¬baire ∧ ¬first-countable`; two-limit sequence is `countable ∧ compact ∧ t1 ∧ sober ∧ second-countable ∧ baire ∧ ¬kc-space`.)
4. **`scott ∧ ¬c-space` (quasicontinuous / non-continuous Scott spaces):** Check what `scott ∧ locally-compact ∧ d-space` (quasicontinuous dcpos) or `scott ∧ noetherian ∧ d-space` or `scott ∧ countable` allows! (For instance, does `scott ∧ noetherian ∧ d-space` force `b-space`, or can a non-continuous dcpo be Noetherian?)
5. **`compact-open-basis ∧ ¬b-space` with `scott` or `noetherian`:** Check whether `scott ∧ compact-open-basis ∧ d-space` forces `b-space` or `sober`.
6. **`baire` under `countable` + `d-space` / `t-d` / `scott`:** Check whether any countable non-$T_1$ Baire obstructions exist beyond `countable ∧ t1 ∧ noetherian ∧ baire → finite`.

---

## 4. Existing Repository Inventory and Operator Calculus

### Existing Spaces in `content/spaces/` (520 spaces + 12 families)

The repository already holds a rich seed of $T_0$ spaces across both the non-Hausdorff and Hausdorff regimes:

- **Finite $T_0$ & Alexandrov:** `sierpinski-space`, `sierpinski-square`, `particular-point-finite`, `pseudocircle`, `finite-discrete`.
- **Infinite Alexandrov (non-$T_1$):** `khalimsky-line`, `khalimsky-omega-one`, `particular-point-countable`, `particular-point-uncountable`, `excluded-point-countable`, `excluded-point-uncountable`, `divisor-topology`, `countable-sum-sierpinski`, `point-plus-sierpinski`.
- **Ray / Order / Scott-like topologies:** `right-order-topologies` (family), `closed-ray-topologies` (family), `left-ray-omega-one`, `left-ray-omega-plus-one`, `closed-ray-bounded-rationals`, `closed-ray-omega-one`, `mixed-ray`, `overlapping-interval`, `nested-interval`, `nested-interval-continuum`, `nested-angles`, `nested-rectangles`.
- **Cofinite, cocountable, and non-Hausdorff $T_1$:** `cofinite-naturals`, `cofinite-reals`, `cofinite-nat-chain`, `cofinite-real-chain`, `cofinite-with-discrete-tail`, `cofinite-left-ray-omega-one`, `cofinite-right-ray-omega-one-plus-one`, `cocountable-reals`, `double-pointed-cocountable`, `hart-modified-cocountable`, `reals-cocountable-point`.
- **Locally Hausdorff / non-KC / non-coherent $T_1$:** `line-two-origins`, `line-countably-many-origins`, `line-uncountably-many-origins`, `circle-two-origins`, `double-origin-plane`, `two-limit-sequence`, `two-limit-lattice`, `sierpinski-circle`, `fortissimo-sierpinski`.
- **Hausdorff ($T_2$) seeds** (covering the 37 $T_2$ rows and feeding `OpenExtension` / `ClosedExtension` / `Product` / `OnePointCompactification`): `discrete-spaces`, `rationals`, `real-line`, `cantor-set`, `omega-one`, `omega-one-plus-one`, `fort-spaces`, `fortissimo-spaces`, `arens-fort-space`, `stone-cech-naturals`, etc.

### Operator Transfer Matrix (Existing Operators, Nonempty $T_0$ Inputs)

| Operator | Behaviour across the 23 properties |
| --- | --- |
| **`Sum` ($X \oplus Y$)** | **Exact conjunction (`P(X ⊕ Y) ↔ P(X) ∧ P(Y)`) for ALL 23 properties** (and ambient `t0`). Gives the full meet-semilattice closure of the base-space pool across every coordinate simultaneously. |
| **`OpenExtension` ($X^\triangledown = X_\bot$, domain lifting)** | Forces `compact = True` and `t1 = kc-space = t2 = zero-dimensional = False`. **Exact `↔` on all remaining 18 properties** (`t-d`, `d-space`, `well-filtered`, `sober`, `alexandrov`, `scott`, `b-space`, `c-space`, `core-compact`, `locally-compact`, `compact-open-basis`, `coherent`, `noetherian`, `finite`, `countable`, `first-countable`, `second-countable`, `baire`). |
| **`ClosedExtension` ($X^+ = X^\top$, top extension)** | Forces `baire = True` and `t1 = kc-space = t2 = zero-dimensional = False`. **Exact `↔`** on `t-d`, `d-space`, `well-filtered`, `sober`, `alexandrov`, `b-space`, `c-space`, `core-compact`, `compact`, `locally-compact`, `compact-open-basis`, `coherent`, `noetherian`, `finite`, `countable`, `first-countable`, `second-countable`. Can **flip `scott` from `True` to `False`** whenever $X$ has a directed set with no upper bound (e.g. $(\mathbb{N}, \le)_{\text{Alex}}^+$). |
| **`Product` ($X \times Y$)** | **Exact `↔`** on `t-d`, `t1`, `t2`, `d-space`, `sober`, `alexandrov`, `b-space`, `c-space`, `core-compact`, `compact`, `locally-compact`, `compact-open-basis`, `noetherian`, `zero-dimensional`, `finite`, `countable`, `first-countable`, `second-countable`. Notably: $X \times \mathbb{S}_2$ flips `t1`/`kc`/`t2`/`zero-dim` to `False` *without* forcing `compact` or `baire`. **Caution (verify conditions before using):** `scott`, `baire`, `kc-space`, `coherent`, `well-filtered` are not unconditionally productive. |
| **`OnePointCompactification` ($X^*$)** | For non-locally-compact $T_2$ inputs (like $\mathbb{Q}$), produces `compact ∧ kc-space ∧ sober ∧ coherent ∧ ¬t2 ∧ ¬locally-compact ∧ ¬core-compact`. |

### Core New Base Spaces to Formalise (Expected — Prioritised)

A modest set of ~12–15 canonical non-Hausdorff constructions covers the key separating phenomena not yet in `content/spaces/`:

1. **$(\mathbb{N}, \le)$ with Alexandrov (= Scott) topology** and **$(\mathbb{N} \cup \{\infty\}, \le)$ with Scott topology**: separates `alexandrov` / `scott` / `noetherian` / `d-space` / `baire` / `b-space` cleanly.
2. **$(\mathbb{R}, \le)$ and $([0, 1], \le)$ with the Scott topology** (upper rays $(a, \infty)$): canonical uncountable $\omega$-continuous non-algebraic domains (`c-space ∧ ¬b-space ∧ second-countable`).
3. **$(\omega_1 + 1, \le)$ with the Scott topology**: compact, Noetherian, algebraic domain (`b-space ∧ sober ∧ scott`) that is **not `first-countable`** (at $\omega_1$).
4. **Power set $\mathcal{P}(\mathbb{N})$ with the Scott topology** (or Cantor-domain $\{0,1\}^{\le \omega}$): canonical uncountable $\omega$-algebraic spectral domain (`b-space ∧ compact ∧ coherent ∧ sober ∧ second-countable ∧ ¬countable ∧ ¬t-d`).
5. **Prime spectrum $\operatorname{Spec}(\mathbb{Z})$** (cofinite + generic point $(0)$): canonical countable Noetherian spectral space (`noetherian ∧ sober ∧ countable ∧ ¬c-space ∧ ¬scott`).
6. **Almost-disjoint Noetherian topology on $\mathbb{N}$** (closed sets generated by an almost-disjoint family $\mathcal{A} \subseteq [\mathbb{N}]^\omega$ of size $\mathfrak{c}$ plus finite sets): `countable ∧ t1 ∧ noetherian ∧ ¬first-countable ∧ ¬second-countable`.
7. **Cantor set with two origins** (gluing two copies of $2^\omega$ along $2^\omega \setminus \{0\}$): `compact ∧ t1 ∧ sober ∧ compact-open-basis ∧ second-countable ∧ baire ∧ ¬coherent ∧ ¬kc-space`.
8. **Johnstone's non-sober dcpo** (Johnstone 1981, $\mathbb{N} \times (\mathbb{N} \cup \{\infty\})$ with the Scott topology): canonical `scott ∧ d-space ∧ countable ∧ ¬well-filtered ∧ ¬sober` space.
9. **Jia–Jung–Li / Kou well-filtered non-sober Scott dcpo** (expected — verify simplest published construction, e.g. Kou's or Jia–Jung–Li 2016): witnesses `scott ∧ well-filtered ∧ ¬sober` (alongside existing `cocountable-reals` for `kc-space ∧ well-filtered ∧ ¬sober`).
10. **Isbell / Hofmann–Lawson core-compact non-locally-compact space** (expected — verify cleanest construction, e.g. Hofmann–Lawson 1978 / Goubault-Larrecq §5.2): witnesses `core-compact ∧ ¬locally-compact ∧ ¬well-filtered`.
11. **Quasicontinuous non-continuous dcpo** (e.g. Gierz–Lawson–Stralka / Goubault-Larrecq §5.1): witnesses `scott ∧ locally-compact ∧ sober ∧ ¬c-space`.
12. **Non-coherent algebraic/continuous domain** (e.g. two minimal points whose upper sets intersect in an infinite antichain, or Johnstone's / Jung's standard example): separates `coherent` cleanly inside the domain strata.
13. **Sober non-Scott $d$-space** (e.g. $C \times \mathbb{S}_2$ — already expressible via `Product(cantor-set, sierpinski-space)`! — and $(\mathbb{N} \cup \{\infty\})$ with a strictly coarser topology than Scott): separates `scott` from `sober`.

---

## 5. Confirmed Scope, Landmark Theorems, and Phased Plan

### Confirmed Owner Decisions (8 December 2026)

- **Slug and title:** `non-hausdorff-domain-theory` — *Non-Hausdorff Topology and Domain Theory* (`monographs/wip/non-hausdorff-domain-theory/`, `content/slices/non-hausdorff-domain-theory.md`, `version: "0.1.0"`, `status: wip`).
- **Property role:** All 11 new properties are added as `role: secondary` (partial-profile compatible with the existing 520 spaces).
- **`v0.1.0` bar:**
  - Complete formalisation of the 11 new properties, the ZFC obstruction core, and the operator transfer calculus (`Sum`, `OpenExtension`, `ClosedExtension`, `Product`, `OnePointCompactification`);
  - Formalisation of the **landmark foundational theorems of non-Hausdorff topology and domain theory** listed below (not just bare classification clauses), woven into the monograph's motivating/structural chapters;
  - Lean-verified classification certificate achieving **0 unresolved size-$\le 2$ combinations** and **complete classifications of the headline layers** (`finite`, `t2`, `alexandrov`, `noetherian`, algebraic/continuous domains, spectral, stably compact), plus an independently audited `v0.1.0` WIP monograph PDF/LaTeX.
- **Git / PR workflow:** Commit verified checkpoints on `non_hausdorff_computer_science`, open a **draft PR** to `main` early on, and push verified checkpoints regularly — **do not merge** until owner review.

### Landmark Domain-Theory and Non-Hausdorff Theorems to Formalise

Alongside the classification obstructions and operator transfers, formalise and showcase the signature theorems of the field in Lean 4:

1. **Hofmann–Mislove theorem:** In a sober space $X$, the map $K \mapsto \{U \in \mathcal{O}(X) : K \subseteq U\}$ is an order-reversing bijection between compact saturated subsets of $X$ and Scott-open filters of the open-set frame $\mathcal{O}(X)$ (with well-filteredness as a direct corollary).
2. **Hofmann–Lawson and Xi–Lawson theorems:** Every sober (and indeed every well-filtered) core-compact $T_0$ space is sober and locally compact; conversely every locally compact space is core-compact.
3. **Continuous and algebraic domain characterisation (Erné / Lawson / Scott):** Under $T_0$, a space is a continuous dcpo in its Scott topology iff it is a sober $C$-space (equivalently a $d$-space $C$-space), and an algebraic dcpo in its Scott topology iff it is a sober $B$-space (equivalently a $d$-space $B$-space).
4. **Erné's $A$/$B$/$C$ and Alexandrov–Kripke equivalences:** `alexandrov ↔ t-d ∧ c-space`, `alexandrov ∧ d-space ↔` ACC poset, `alexandrov ∧ noetherian ↔` wqo poset, `finite ↔ alexandrov ∧ noetherian ∧ d-space` (Ramsey), and `t-d ∧ scott → alexandrov`.
5. **Exponentiability in $\mathbf{Top}$ (Day–Kelly / Isbell / Escardó–Heckmann):** Core-compact spaces are precisely the exponentiable objects in $\mathbf{Top}$ (or at minimum: for every core-compact $X$, the Isbell/Scott-open topology on $C(X, \mathbb{S}_2) \cong \mathcal{O}(X)$ and on $C(X, Y)$ makes evaluation continuous and currying a bijection; and conversely if $\operatorname{ev} : C(X, \mathbb{S}_2) \times X \to \mathbb{S}_2$ is continuous for some topology on $\mathcal{O}(X)$, then $X$ is core-compact).
6. **Baire category theorem for locally compact sober spaces:** Every locally compact sober space is a Baire space (extending Mathlib's `BaireSpace.of_t2Space_locallyCompactSpace` to the non-Hausdorff sober regime).
7. **Patch topology and stably compact / spectral duality (Nachbin / Hochster):** For a stably compact space $X$, the co-compact topology $\tau^d$ and patch topology $\tau^{\mathrm{patch}} = \tau \vee \tau^d$ make $(X, \tau^{\mathrm{patch}})$ compact Hausdorff (and compact zero-dimensional / Priestley when $X$ is spectral), yielding `t1 ∧ stably-compact ↔ compact ∧ t2` and `t1 ∧ spectral ↔ Stone` (and more generally `t1 ∧ well-filtered ∧ coherent ∧ locally-compact → t2`).
8. **Kleene / Tarski fixed-point theorem on $d$-spaces:** Every continuous self-map $f : X \to X$ on a $d$-space with a bottom element $\bot$ (such as any domain lifting $X_\bot$) has a least fixed point $\bigvee_{n \in \mathbb{N}} f^n(\bot)$ — directly connecting the topological $d$-space axiom to recursive definitions in denotational semantics.

### Phased Implementation Plan

1. **Phase 0 — Lean foundation, property records, & draft PR:**
   - Pull pinned Mathlib cache (`lake exe cache get`) and verify exact Mathlib declarations (`QuasiSober`, `Topology.IsScott`, `specializationOrder`, `NoetherianSpace`).
   - Implement the 11 new predicates and their homeomorphism-invariance lemmas in `lean/TopologyByExample/Theorems/DomainTheoryDefs.lean`.
   - Add the 11 new `role: secondary` property pages under `content/properties/`, verify build/tests, commit, push, and open the **draft PR** to `main`.
2. **Phase 1 — Landmark theorems, obstruction core, & operator transfer calculus:**
   - Formalise the 8 landmark theorems above alongside the ~35+ ZFC obstruction theorems in `lean/TopologyByExample/Theorems/` and `content/theorems/`.
   - Formalise the `Sum`, `OpenExtension`, `ClosedExtension`, `Product`, and `OnePointCompactification` transfer rules for the 11 new properties.
   - Audit the 6 frontier implication questions from Section 3 to sharpen the SAT projection below 2,027.
3. **Phase 2 — Seed evaluation & automated sweep:**
   - Evaluate the 11 new properties on the best ~30–40 existing `content/spaces/` seeds.
   - Scaffold `content/slices/non-hausdorff-domain-theory.md` (`ambient: [t0]`) and run the construction-search / study-automation pipeline to measure baseline coverage and expose the minimal unresolved frontier.
4. **Phase 3 — Targeted domain-theory constructions & frontier closure:**
   - Formalise the core new base spaces in Section 4 (Johnstone's dcpo, $\operatorname{Spec}(\mathbb{Z})$, $\mathcal{P}(\mathbb{N})_{\text{Scott}}$, $(\mathbb{R}, \text{Scott})$, $(\omega_1+1, \text{Scott})$, Cantor with two origins, almost-disjoint Noetherian $\mathbb{N}$, Jia–Jung–Li / Kou, Isbell / Hofmann–Lawson, quasicontinuous non-continuous dcpo, etc.) in batches driven by ranked frontier coverage.
   - Close all size-$\le 2$ combinations and all headline layers (`finite`, `t2`, `alexandrov`, `noetherian`, algebraic/continuous domains, spectral, stably compact).
5. **Phase 4 — WIP Monograph `v0.1.0` (`monographs/wip/non-hausdorff-domain-theory/`):**
   - Build and independently audit the data-backed `v0.1.0` WIP monograph (motivating chapters, landmark theorems, operator calculus, base spaces, classification tables, frontier analysis), run the full finishing gate (`lake build --wfail`, `lake lint`, `pytest`, monograph build), and push to the draft PR for owner review.

---

This note was written by Antigravity (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
