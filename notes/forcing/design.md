# Classic $M[G]$ Forcing in Lean 4: Architecture and Build Plan

This is the plan from which the forcing library was built. The [README of the library](../../lean/TopologyByExample/Forcing/README.md) describes it as it is now.

## 1. Aim and Scope

We want to build a classic **countable transitive model ($M[G]$) forcing library** inside this repository. In keeping with an accretive ("big ball of mud", complimentary) approach, it should start with a minimal, rock-solid vertical slice and grow on demand as we formalize:

1. **Benchmark:** the forcing portions of Halbeisen’s *Combinatorial Set Theory* (roughly Parts III–IV, skipping choiceless symmetric models in Ch. 17 unless needed later),
2. **Primary near-term client:** research work on the Hausdorff compacta monograph (ccc forcings, finite-support iterations, Martin’s Axiom, direct forcing of Boolean algebras / Stone spaces, and later countable-support iterations / Axiom A / proper forcing / side conditions),
3. **Next horizon:** Polish spaces and descriptive set theory (Borel codes, $\Pi^1_1$ and Shoenfield $\Sigma^1_2$ absoluteness, tree forcings, Cichoń’s diagram, and Lévy collapse / Solovay’s model),
4. **Longer-term side tour ("Set Theory by Example"):** A study mirroring `topology-by-example` itself, where **models of ZFC (`CTM`)** play the role of spaces, **set-theoretic axioms and cardinal-invariant statements** play the role of properties, **ZFC implications** (`∀ M [TransitiveModel M], P M → Q M`) rule out impossible combinations, and **forcing/inner-model constructions** witness every realizable combination simultaneously.

We deliberately choose **classic $M[G]$ forcing** over Boolean-valued models ($V^{\mathbb{B}}$). While $V^{\mathbb{B}}$ (as used by Flypitch) gives a shorter path to a standalone proof of $\operatorname{Con}(\neg\mathrm{CH})$, it fights you on iterated forcing, fusion, elementary submodels $N \prec H(\theta)$, direct topological constructions, intermediate extensions $M \subseteq M[G_\alpha] \subseteq M[G]$, and descriptive-set-theoretic absoluteness. Classic $M[G]$ forcing pays a slightly higher upfront cost in Milestone 1–2 and pays it back many times over in every later layer.

---

## 2. A Two-Minute Field Guide to Reading the Lean Sketches Below

If you are coming from mathematics + software engineering and are new to Lean 4, these six concepts are enough to read every code sketch in this document:

| Lean concept | Math / Software analogy | Why it shows up here |
|---|---|---|
| `Type u` vs `Prop` | Data types vs. proof-irrelevant booleans. Two proofs of the same `Prop` are considered identical by Lean. | Sets (`ZFSet`) and formulas (`ZFFormula`) live in `Type`; statements like `x ∈ M` or `M ⊨ φ` live in `Prop`. |
| **Universes** (`Type 0`, `Type 1`, `Type u`) | A hierarchy of Grothendieck universes preventing Russell’s paradox (`Type 0 : Type 1 : Type 2 ...`). | Mathlib’s `ZFSet.{u}` lives in `Type (u + 1)`. That means Lean’s ambient universe *already* contains a set-sized model of all of ZFC! |
| `structure` | A record / struct (a product of named fields, some of which may be proofs of invariants). | Used for `TransitiveModel`, `ForcingPoset`, `CompleteEmbedding`. |
| `class` and `[...]` | An interface / trait (like Rust traits or Haskell typeclasses) whose instances Lean finds automatically. | Writing lemmas over `[TransitiveModel M]` lets the same theorem work automatically in $M$, $M[G]$, and $M[G_\alpha]$. |
| `inductive` | An algebraic data type (tagged union / AST). | Used for `ZFFormula` (the syntax tree of first-order set-theory formulas). |
| `{ x : A // P x }` | A subtype: a pair `⟨x, h⟩` of a value `x : A` and a proof `h : P x`. | Used when restricting a type to elements satisfying a predicate. |
| **Tactics** (`by ...`) | Compile-time proof-term generators. Lean’s kernel still checks the final proof term completely. | Our secret weapon for automating $\Delta_0/\Delta_1$ absoluteness and definability proofs so we avoid manual boilerplate. |

---

## 3. Architecture Overview

The library is organized in six layers. Layers 0–4 form the core engine (Milestones 1–2); Layer 5 is an optional ~200-line proof-theoretic wrapper; Layer 6 accretes on demand.

```
Layer 6 (Demand-driven accretion)
  ├── Single-step forcings: Cohen, Collapse, Random, Hechler, Suslin  [Milestone 3+]
  ├── Iterations: P * Q̇, finite-support iterations, Solovay–Tennenbaum, MA, SH
  ├── Compacta in M: Boolean algebras & Stone duality, closed subspaces of [0,1]^κ
  ├── Tree/CS forcings: Axiom A, fusion (Sacks/Miller/Mathias/Laver), H(θ), Properness
  └── Polish spaces / DST: Borel codes, Shoenfield Σ¹₂ absoluteness, Lévy collapse / Solovay
─────────────────────────────────────────────────────────────────────────────────────
Layer 5 (Optional thin wrapper, ~200 LOC)
  └── Hilbert/ND deduction (⊢) + Soundness (T ⊢ φ → ∀ M, M ⊨ T → M ⊨ φ)
─────────────────────────────────────────────────────────────────────────────────────
Layer 4 (Core Forcing Engine)                                         [Milestone 2]
  ├── Posets, dense sets, Rasiowa–Sikorski existence of M-generic G
  ├── P-names, check names x̌, Ġ, valuation τ^G, generic extension M[G]
  ├── Kunen weak forcing (p ⊩* φ): atomic rank recursion + syntactic compound lift
  ├── Definability Lemma, Truth Lemma, ZFC axioms in M[G] (nice names for Powerset)
  └── Complete embeddings (Q ⋖ P), products, quotient/factoring, automorphisms
─────────────────────────────────────────────────────────────────────────────────────
Layer 3 (Internal ZFC Library — polymorphic over any TransitiveModel M)
  └── Pairs, relations, functions, ω, ordinals, rank, transfinite recursion,
      cardinals, Δ-system lemma, trees, posets                        [Milestones 1–3]
─────────────────────────────────────────────────────────────────────────────────────
Layer 2 (Internal Syntax & Automated Absoluteness)                    [Milestone 1]
  ├── Slim inductive ZFFormula (∈, =, ¬, ∧, ∃ with de Bruijn indices)
  ├── Realize M φ env : Prop  (Tarski satisfaction in M)
  └── Compositional IsDelta0 / IsSigma1 / IsDelta1 / Definable M + tactic automation
─────────────────────────────────────────────────────────────────────────────────────
Layer 1 (Transitive Models & CTM Existence)                           [Milestone 1]
  ├── TransitiveModel (transitive class M : Set ZFSet.{u} satisfying ZFC)
  ├── TransitiveSubmodel M N (first-class inclusion M ⊆ N)
  └── ZFSet.{u} --(Mathlib Downward Löwenheim–Skolem)--> countable N ≺ V
                --(Mostowski Collapse)--> concrete CTM M : Set ZFSet.{u}
─────────────────────────────────────────────────────────────────────────────────────
Layer 0 (Already in pinned Mathlib)
  └── Mathlib.SetTheory.ZFC (PSet, ZFSet, Ordinal, Rank, Cardinal)
      Mathlib.ModelTheory   (FirstOrder.Language, BoundedFormula, Skolem / DLS)
```

---

## 4. The Proof-Theoretic Boundary (What We Need vs. What We Skip)

In a textbook written inside ZFC (Kunen Ch. VII, Halbeisen Ch. 15–16), forcing looks heavily proof-theoretic for **two separate reasons**. In Lean, those two reasons split apart cleanly:

1. **Getting a countable transitive model (we can skip finite-fragment reflection):**
   In ZFC, Gödel’s Second Incompleteness Theorem prevents proving "a model of ZFC exists," so textbooks must use the Reflection Theorem to build CTMs of arbitrary *finite fragments* $\mathrm{ZFC}_0 \subset \mathrm{ZFC}$ and finish by compactness/proof-finiteness.
   In Lean, `ZFSet.{u}` is *already* a genuine model of full ZFC in `Type (u + 1)`. Applying Mathlib’s Downward Löwenheim–Skolem theorem and a ~100-line Mostowski Collapse immediately produces a concrete countable transitive model `M` of all of ZFC.
   Crucially, we still **state every forcing theorem parametrically over an arbitrary CTM `M`**:
   ```lean
   -- Every forcing theorem has this shape: agnostic to how M was obtained.
   theorem exists_cohen_not_CH (M : CTM) :
       ∃ G, IsGeneric M (cohenPoset M) G ∧ Satisfies (M[G]) notCH
   ```
   We only plug in the `ZFSet`-derived CTM when we want an unconditional `∃ M : CTM, M ⊨ ...`. If we ever want finitary $\operatorname{Con}(\mathrm{ZFC}) \to \operatorname{Con}(\mathrm{ZFC} + \varphi)$ without higher universes, finite-fragment reflection can be added later without touching any forcing proof.

2. **Proving Separation and Replacement in $M[G]$ (the unavoidable syntactic core):**
   Even for a fixed CTM `M`, we cannot define $p \Vdash \varphi$ for arbitrary Lean `Prop`-valued predicates $\varphi$ — we must define it by recursion on a **syntactic type of first-order formulas `ZFFormula`** so that we can prove the Definability Lemma and Truth Lemma and deduce that $M[G]$ satisfies the full Separation and Replacement schemas.

3. **Two huge simplifications compared to Isabelle/ZF:**
   - **No Gödel-coding of formulas inside $M$ in Tier 0–2!** Because Lean has a genuine inductive type `ZFFormula : Type`, we quantify `∀ φ : ZFFormula` in the ambient metalanguage. Atomic forcing ($p \Vdash^* \sigma = \tau$ and $p \Vdash^* \sigma \in \tau$) is defined by a single well-founded rank recursion *inside* $M$, and compound forcing (`forces : ZFFormula → ZFFormula`) is a simple syntactic formula transformer in Lean! By Kunen’s standard argument, that is all Separation and Replacement in $M[G]$ need. We only need internal coded formulas and set-satisfaction (`sats A φ env` for a *set* $A \in M$) later in Tier 3, when formalizing $N \prec H(\theta)^M$ for proper forcing or Gödel’s $L$.
   - **Optional ~200-line syntactic independence:** If we also want `¬ ZFC ⊢ ¬φ`, we only need to define a small Hilbert/natural-deduction calculus `Provable T φ` and prove **Soundness** (`Provable T φ → ∀ M, Models M T → Satisfies M φ`). We do **not** need Gödel’s completeness theorem.

---

## 5. Detailed Design of the Core Layers

### 5.1 Representing Models as Transitive Subsets of `ZFSet.{u}`

**Key design decision:** represent a transitive model not as an arbitrary abstract type `(M : Type u)` with a custom membership relation `∈ₘ`, but as a **transitive subclass `M : Set ZFSet.{u}`** (using `ZFSet`'s built-in `∈`).

Why this is a massive ergonomics win in Lean:
- **Zero coercions between models:** Every element of $M$, $M[G]$, $M[G_\alpha]$, and $V = \mathtt{ZFSet}.\{u\}$ has the **exact same Lean type `ZFSet.{u}`**. An ordinal $\alpha \in M$ is literally the same term in $M[G]$, with no embedding maps $\iota : M \hookrightarrow M[G]$ to rewrite through!
- **Extensionality and Foundation are free:** Every transitive subset of `ZFSet.{u}` inherits extensionality and well-foundedness of `∈` automatically from `ZFSet.{u}`.
- **Submodels are just `⊆`:** `M ⊆ M[G]` is ordinary `Set.Subset`. And `Set.univ : Set ZFSet.{u}` (all of $V$) is itself a `TransitiveModel`, so any lemma proved for `[TransitiveModel M]` works for $V$, $M$, and $M[G]$ uniformly.
- **No loss of generality for CTMs:** By the Mostowski Collapse Theorem, *every* countable well-founded extensional model of ZFC is isomorphic to a countable transitive subset of `ZFSet.{0}` (in fact, to an element `m : ZFSet.{0}` via `m.toSet`).
- **Absolute operations need no duplication:** For $\Delta_0$/absolute operations like empty set, unordered/ordered pairs, union, and $\omega$, we reuse `ZFSet.empty`, `ZFSet.pair`, `ZFSet.sUnion`, `ZFSet.omega` directly and merely prove closure (`x ∈ M → y ∈ M → ZFSet.pair x y ∈ M`) and absoluteness!
- **Composable models for "Set Theory by Example":** Because forcing maps any `CTM` to another `CTM` (`M ↦ M[G]`) and inner models like $L^M$ will map any `CTM` to another `CTM`, chaining constructions (e.g., collapse to $\mathrm{CH}$, then iterate) is ordinary composition — and ZFC implications between axioms (`∀ M [TransitiveModel M], P M → Q M`) mirror topological implications (`∀ X [TopologicalSpace X], P X → Q X`) directly.

Illustrative Lean sketch (the library now obtains both structures from more general ones for ZF with
a chosen extra hypothesis; see `lean/TopologyByExample/Forcing/Model/Basic.lean`):

```lean
-- A transitive class M ⊆ ZFSet.{u} satisfying first-order ZFC.
-- (Here `Set ZFSet.{u}` is Lean's type of predicates `ZFSet.{u} → Prop`.)
class TransitiveModel (M : Set ZFSet.{u}) : Prop where
  trans       : ∀ ⦃x y⦄, x ∈ M → y ∈ x → y ∈ M
  nonempty    : M.Nonempty
  pair_mem    : ∀ ⦃x y⦄, x ∈ M → y ∈ M → ZFSet.pair x y ∈ M
  sUnion_mem  : ∀ ⦃x⦄, x ∈ M → ZFSet.sUnion x ∈ M
  omega_mem   : ZFSet.omega ∈ M
  -- Internal powerset: { y ∈ M | y ⊆ x } is an element of M
  powerset    : ∀ ⦃x⦄, x ∈ M → ∃ p ∈ M, ∀ y, y ∈ p ↔ y ∈ M ∧ y ⊆ x
  -- Separation for every first-order formula φ with parameters in M
  separation  : ∀ (φ : ZFFormula) (params : List ZFSet.{u}),
                (∀ p ∈ params, p ∈ M) → ∀ a ∈ M,
                ∃ b ∈ M, ∀ x, x ∈ b ↔ x ∈ a ∧ Realize M φ (x :: params)
  -- Collection (slightly cleaner to prove in M[G] than functional Replacement,
  -- and implies Replacement given Separation)
  collection  : ∀ (φ : ZFFormula) (params : List ZFSet.{u}),
                (∀ p ∈ params, p ∈ M) → ∀ a ∈ M,
                (∀ x ∈ a, ∃ y ∈ M, Realize M φ (x :: y :: params)) →
                ∃ b ∈ M, ∀ x ∈ a, ∃ y ∈ b, Realize M φ (x :: y :: params)
  -- Choice: every set in M can be well-ordered inside M
  choice      : ∀ ⦃a⦄, a ∈ M → ∃ r ∈ M, IsWellOrderIn M r a

-- A countable transitive model of ZFC.
structure CTM where
  carrier : Set ZFSet.{u}
  [model  : TransitiveModel carrier]
  countable : carrier.Countable

-- Inclusion of transitive models (e.g. M ⊆ M[G], M ⊆ M[G_α] ⊆ M[G], M ⊆ V).
class TransitiveSubmodel (M N : Set ZFSet.{u})
    [TransitiveModel M] [TransitiveModel N] : Prop where
  subset : M ⊆ N
```

Proving Collection in $M[G]$ avoids proving uniqueness of witnesses inside $M$.
Collection and Separation give `TransitiveModel.replacement` directly.
The converse in full ZF uses Foundation and Power Set in the argument by ranks.

### 5.2 Constructing a CTM via Mathlib’s Löwenheim–Skolem + Mostowski Collapse

1. Define `L_set : FirstOrder.Language` in `Mathlib.ModelTheory` with a single binary relation symbol `mem` and no function symbols, and equip `ZFSet.{u}` with the obvious `L_set.Structure`.
2. Prove a small translation theorem showing that for every `φ : ZFFormula`, `Realize Set.univ φ env` agrees with `Mathlib.ModelTheory`'s `Sentence`/`BoundedFormula.Realize` on `ZFSet.{u}` (with `mem` interpreted as `∈`).
3. Invoke Mathlib’s **Downward Löwenheim–Skolem** (`FirstOrder.Language.exists_elementarySubstructure_card_eq`) to obtain a countable elementary substructure `N ⪯ ZFSet.{u}`.
4. Prove the **Mostowski Collapse Theorem** (by well-founded recursion on `ZFSet.IsWellFounded` restricted to `N`):
   ```lean
   -- π(x) = { π(y) | y ∈ N ∧ y ∈ x }
   noncomputable def mostowskiCollapse (N : Set ZFSet.{u}) (x : N) : ZFSet.{u} := ...
   ```
   Show `mostowskiCollapse N` is an `∈`-isomorphism from `N` onto a countable transitive set `M : Set ZFSet.{u}`. Because `N ⪯ ZFSet.{u}` satisfies all of first-order ZFC, `M` is a `CTM`!

### 5.3 Internal Syntax (`ZFFormula`) and Automated Absoluteness

We keep `ZFFormula` as small as possible — five constructors using **de Bruijn indices** (where variable `0` means the innermost bound variable or first free slot in `env : List ZFSet.{u}`, variable `1` the next, etc.):

```lean
inductive ZFFormula : Type
  | mem    (i j : Nat)                    -- v_i ∈ v_j
  | eq     (i j : Nat)                    -- v_i = v_j
  | not    (φ : ZFFormula)                -- ¬ φ
  | and    (φ ψ : ZFFormula)              -- φ ∧ ψ
  | exists (φ : ZFFormula)                -- ∃ v_0, φ   (existing vars shift by +1)
```

From these five constructors we define standard derived syntax (`or`, `imp`, `iff`, `forall`, bounded quantifiers `bExists i φ` for `∃ x ∈ v_i, φ`, and `bForall i φ` for `∀ x ∈ v_i, φ`) as ordinary functions `→ ZFFormula`.

**Tarski satisfaction in `M`:**
```lean
def Realize (M : Set ZFSet.{u}) : ZFFormula → List ZFSet.{u} → Prop
  | .mem i j,  env => env.getD i ∅ ∈ env.getD j ∅
  | .eq i j,   env => env.getD i ∅ = env.getD j ∅
  | .not φ,    env => ¬ Realize M φ env
  | .and φ ψ,  env => Realize M φ env ∧ Realize M ψ env
  | .exists φ, env => ∃ x ∈ M, Realize M φ (x :: env)
```

**Why this eliminates Isabelle/ZF’s biggest pain point — the Definability/Absoluteness layer:**

Rather than hand-writing de Bruijn formulas every time we want to apply Separation or Replacement inside `M`, we build a compositional layer of **semantic predicates paired with definability witnesses**:

- **`IsDelta0Formula (φ : ZFFormula) : Prop`**: syntactic predicate saying every quantifier in `φ` is bounded (`∃ x ∈ v_k`, `∀ x ∈ v_k`).
- **Master Absoluteness Theorem** (proved once, by a 20-line induction on `φ`):
  If `IsDelta0Formula φ`, `M ⊆ N` are transitive, and all entries of `env` lie in `M`, then:
  $$\mathtt{Realize}\ M\ \varphi\ \mathtt{env} \iff \mathtt{Realize}\ N\ \varphi\ \mathtt{env}.$$
  In particular, taking $N = \mathtt{Set.univ}$, every $\Delta_0$ formula in $M$ means *literally the exact same thing* as in ambient `ZFSet.{u}`!
- **Compositional `Definable M` predicate** (for `n`-ary relations `P : (Fin n → ZFSet.{u}) → Prop` and partial/total functions `F` whose graph is definable):
  - Proved closed under `¬`, `∧`, `∨`, `→`, `↔`, `∃ x ∈ M`, `∀ x ∈ M`, `∃ x ∈ y`, `∀ x ∈ y`, substitution of variables, fixed parameters `c ∈ M`, and composition with definable functions!
  - Tagged with a small Lean 4 tactic (e.g., `definable_tac` or an `aesop` rule set `@[definable]`) that discharges `Definable M (fun x => ...)` automatically by applying the closure lemmas!
- **Same pattern for `IsDelta0` / `IsSigma1` / `IsDelta1`:**
  - `IsSigma1` is upward-absolute across any `TransitiveSubmodel M N` (`P^M → P^N`).
  - `IsDelta1` (both $\Sigma_1$ and $\Pi_1$ in ZFC) is fully absolute across `TransitiveSubmodel M N` (`P^M ↔ P^N`).
  - This automatically covers ordered pairs (Kuratowski), Cartesian products, relations, functions, domain/range, $\omega$, finite sequences, `IsOrdinal`, `IsLimitOrdinal`, rank, transfinite recursion, well-foundedness of relations/trees, and `ForcingPoset`!

### 5.4 The Core Forcing Engine (Kunen’s Weak Forcing)

**Orientation convention (fixed once and for all):** We follow **Kunen and Halbeisen**:
- A forcing poset `(P, le, one)` in `M` has `one ∈ P` as the **weakest (largest)** condition (`∀ p ∈ P, p ≤ one`), and `p ≤ q` means **`p` is stronger than / extends `q`** (carries more information).
- Compatibility: `Compat P p q` means `∃ r ∈ P, r ≤ p ∧ r ≤ q`.
- Generic filter `G ⊆ P`: nonempty, upward-closed (`p ∈ G → p ≤ q → q ∈ G`), pairwise compatible inside `G`, and meets every dense `D ∈ M`.

**Core constructions & theorems:**

1. **Rasiowa–Sikorski Lemma:** If `M` is countable and `p ∈ P`, there exists an `M`-generic filter `G` with `p ∈ G`. (Enumerate the countably many dense sets `D_n ∈ M` and build a descending chain `p = p_0 ≥ p_1 ≥ ...` with `p_{n+1} ∈ D_n`, then take its upward closure.)
2. **$\mathbb{P}$-names and valuation:**
   - Inside `M`: `IsName P τ` means every element of `τ` is a Kuratowski ordered pair `⟨σ, p⟩` with `p ∈ P` and `IsName P σ` (defined by well-founded recursion on `∈` — $\Delta_1$-absolute!).
   - Canonical names: `check x = { ⟨check y, one⟩ | y ∈ x }` (for `x ∈ M`) and `G_dot = { ⟨check p, p⟩ | p ∈ P }`.
   - Valuation in `ZFSet.{u}` (by well-founded recursion on `ZFSet`):
     $$\tau^G = \{ \sigma^G \mid \exists p \in G,\, \langle \sigma, p \rangle \in \tau \}.$$
   - Generic extension: `genericExtension M P G := { x : ZFSet.{u} | ∃ τ ∈ M, IsName P τ ∧ val G τ = x }`.
   - Immediate properties: `genericExtension M P G` is transitive, countable, contains `M` (via `val G (check x) = x`), contains `G` (via `val G G_dot = G`), and has the same ordinals as `M`.
3. **Kunen’s weak forcing relation $p \Vdash^* \varphi$:**
   - **Atomic cases** (`ForcesEq M P p σ τ` and `ForcesMem M P p σ τ`) are defined by **mutual well-founded recursion on `(rank σ, rank τ)`**:
     - $p \Vdash^* \sigma = \tau$ iff for every $\langle \pi, s \rangle \in \sigma$, $\{ q \le p \mid q \le s \to \exists \langle \rho, t \rangle \in \tau,\, q \le t \land q \Vdash^* \pi = \rho \}$ is dense below $p$, and symmetrically with $\sigma$ and $\tau$ swapped.
     - $p \Vdash^* \sigma \in \tau$ iff $\{ q \le p \mid \exists \langle \rho, t \rangle \in \tau,\, q \le t \land q \Vdash^* \sigma = \rho \}$ is dense below $p$.
   - Because this is a single transfinite recursion on rank, **the Transfinite Recursion Theorem inside `M`** yields two fixed `ZFFormula`s `forcesEqFormula` and `forcesMemFormula` that define `ForcesEq` and `ForcesMem` inside `M`!
   - **Compound cases** are defined by a **syntactic function `forcesFormula : ZFFormula → ZFFormula`**:
     - `forcesFormula (.mem i j)` $\mapsto$ `forcesMemFormula` applied to `(p, P, v_i, v_j)`
     - `forcesFormula (.eq i j)` $\mapsto$ `forcesEqFormula` applied to `(p, P, v_i, v_j)`
     - `forcesFormula (.not φ)` $\mapsto$ `∀ q ∈ P, q ≤ p → ¬ forcesFormula φ (q, ...)`
     - `forcesFormula (.and φ ψ)` $\mapsto$ `forcesFormula φ ∧ forcesFormula ψ`
     - `forcesFormula (.exists φ)` $\mapsto$ `∀ q ∈ P, q ≤ p → ∃ r ∈ P, r ≤ q ∧ ∃ τ ∈ M, IsName P τ ∧ forcesFormula φ (r, τ, ...)`
4. **The Forcing Theorem:**
   - **Definability Lemma:** Automatic from the construction above (`p ⊩* φ` *is* `Realize M (forcesFormula φ)`!).
   - **Density / Extension Lemma:** `p ⊩* φ` is downward-closed in `p`, and holds iff `{ q ≤ p | q ⊩* φ }` is dense below `p`.
   - **Truth Lemma** (by structural induction on `φ : ZFFormula`, with rank induction for the atomic base cases):
     $$\mathtt{Realize}\ (M[G])\ \varphi\ (\tau_1^G, \dots, \tau_k^G) \iff \exists p \in G,\; p \Vdash^* \varphi(\tau_1, \dots, \tau_k).$$
5. **Verification of ZFC in $M[G]$:**
   - **Extensionality, Foundation:** inherited from `ZFSet.{u}`!
   - **Pairing, Union, Infinity:** direct 5-line name constructions (`upairName`, `unionName`, `check ω`).
   - **Separation:** given `φ`, `a = τ^G`, and parameters `vec_b = vec_σ^G`, build inside `M` (using Separation in `M` on `forcesFormula φ`) the name:
     $$\rho = \{ \langle \pi, p \rangle \mid \pi \in \operatorname{dom}(\tau) \land p \in P \land p \Vdash^* (\pi \in \tau \land \varphi(\pi, \vec\sigma)) \}.$$
   - **Collection:** apply Collection in `M` to the relation $R(\pi, p, \eta) :\equiv (p \Vdash^* \varphi(\pi, \eta, \vec\sigma))$ over $\operatorname{dom}(\tau) \times P$ to collect a bounding set $B \in M$ of names, then form $B \times \{\mathbf{1}\}$.
   - **Powerset (via nice names):** Every subset $Y \subseteq \tau^G$ in $M[G]$ has a **nice name** $\bigcup_{\pi \in \operatorname{dom}(\tau)} \{\pi\} \times A_\pi$ where each $A_\pi \subseteq P$ is an antichain (or arbitrary subset) in `M`. The set of all nice names for subsets of $\tau$ exists in `M` by Powerset in `M`! *(Bonus: counting nice names with antichains immediately yields the cardinal arithmetic bounds $(2^\kappa)^{M[G]}$ in Milestone 3!)*
   - **Choice:** well-order `dom(τ)` in `M`, then transfer that well-ordering to `τ^G` via a name.
6. **Complete embeddings, products, factoring, automorphisms (Tier 0/1 seam):**
   - Include `CompleteEmbedding M Q P` (order- and incompatibility-preserving map taking maximal antichains to maximal antichains), `ProductForcing M P Q` ($M[G \times H] = M[G][H]$), and `PosetAutomorphism M P` (automorphism $\pi \in M$ induces a name automorphism $\tilde\pi$ with $p \Vdash^* \varphi(\vec\tau) \iff \pi(p) \Vdash^* \varphi(\tilde\pi(\vec\tau))$). These take modest effort once the core forcing theorem is done and unlock iterations, homogeneity of Cohen/Lévy collapse, and Solovay’s model.

---

### 5.5 Connecting Forcing to Hausdorff Compacta and Polish Spaces

Because Mathlib’s `TopologicalSpace X` quantifies over ambient Lean `Set X` rather than $\mathcal{P}^M(X)$, topological applications work in **two complementary modes**:

1. **Axiom-mediated mode (lowest friction, maximizes reuse of existing Mathlib topology):**
   Use the forcing engine to prove `∃ G, M[G] ⊨ A` for a combinatorial or forcing axiom $A$ ($\mathrm{CH}$, $\neg\mathrm{CH}$, $\mathrm{MA}(\kappa)$, $\mathfrak{p} = \mathfrak{c}$, Suslin tree / $\mathrm{SH}$, $\mathrm{OCA}$, $\mathrm{PFA}$, cardinal invariant separations), while proving `A → topological theorem` in ordinary Mathlib topology — matching the existing pattern in `lean/TopologyByExample/Axioms/`.
2. **Direct-in-$M[G]$ mode (for constructions that force a compactum or Polish-space witness directly):**
   Formalize the relevant objects directly over `[TransitiveModel M]`:
   - **Zero-dimensional Hausdorff compacta** via **Stone duality**: a Boolean algebra $\mathcal{B} \in M[G]$ is a purely algebraic/combinatorial object inside `M[G]`, far lighter than rebuilding all of `Mathlib.Topology` inside `M`.
   - **General Hausdorff compacta** via closed subspaces of $[0,1]^\kappa$, inverse limits, or Wallman/lattice bases inside `M[G]`.
   - **Polish spaces / DST** via Baire space $\omega^\omega$ and Cantor space $2^\omega$ inside `M` (which are literally function spaces in `M`!), Borel codes (well-founded labeled trees on $\omega$), and $\Pi^1_1$/$\Sigma^1_2$ absoluteness between `M` and `M[G]`.

---

## 6. Proposed Lean Module Layout

Following the repository’s Lean 4 `module` conventions, everything lives directly in the main library under `lean/TopologyByExample/Forcing/` (with this worktree aiming to merge only once Milestone 3 is complete):

```
lean/TopologyByExample/Forcing/
├── Syntax.lean              -- ZFFormula, derived connectives, de Bruijn shifting
├── Semantics.lean           -- Realize M φ env, TransitiveModel, TransitiveSubmodel, CTM
├── Mostowski.lean           -- L_set bridge to Mathlib.ModelTheory, DLS + Mostowski collapse → Nonempty CTM
├── Absoluteness.lean        -- IsDelta0Formula, Δ₀/Σ₁/Δ₁ absoluteness, Definable M combinators + tactic
├── Internal/
│   ├── Basic.lean           -- Pairs, products, relations, functions, domain/range inside TransitiveModel M
│   ├── Ordinals.lean        -- ω, IsOrdinal, Rank, Transfinite Recursion inside M
│   ├── Cardinals.lean       -- Equinumerosity, Initial ordinals (ℵ_α), cofinality, Δ-system lemma inside M
│   └── Poset.lean           -- ForcingPoset, dense sets, antichains, ccc, κ-closed inside M
├── Generic.lean             -- IsGeneric, Rasiowa–Sikorski existence of M-generic G
├── Names.lean               -- IsName, check, G_dot, val G τ, genericExtension M[G], nice names
├── Relation.lean            -- Atomic weak forcing (rank recursion in M) + syntactic forcesFormula
├── Theorem.lean             -- Density Lemma, Definability Lemma, Truth Lemma
├── ExtensionZFC.lean        -- TransitiveModel (M[G]), TransitiveSubmodel M (M[G])
├── Embeddings.lean          -- CompleteEmbedding, ProductForcing, PosetAutomorphism (homogeneity)
├── Preservation.lean        -- ccc preserves cardinals/cofinalities; σ-closed adds no new ω-sequences; nice-name bounds
├── Soundness.lean           -- Small deduction calculus + Soundness for ¬ ZFC ⊢ ¬φ
└── Examples/
    ├── Cohen.lean           -- Add(ω, κ), ccc via Δ-system, Con(¬CH) + Cohen reals
    └── Collapse.lean        -- Col(ω₁, κ), σ-closed, Con(CH) without L
```

---

## 7. Milestones and Verification Criteria

### Milestone 1: CTM & Automated Absoluteness Skeleton
- **Deliverables:** `Syntax.lean`, `Semantics.lean`, `Mostowski.lean`, `Absoluteness.lean`, `Internal/Basic.lean`, `Internal/Ordinals.lean`.
- **Done looks like:**
  - `Nonempty CTM` is proved from Mathlib’s `ZFSet` + Downward Löwenheim–Skolem + Mostowski Collapse (zero `sorry`s, zero new axioms).
  - `Definable M` tactic/combinators automatically discharge definability and absoluteness for ordered pairs, functions, $\omega$, ordinals, rank, and transfinite recursion inside any `[TransitiveModel M]`.

### Milestone 2: The Core Forcing Theorem
- **Deliverables:** `Internal/Poset.lean`, `Generic.lean`, `Names.lean`, `Relation.lean`, `Theorem.lean`, `ExtensionZFC.lean`.
- **Done looks like:**
  - For any `M : CTM`, forcing poset `P` in `M`, and `p ∈ P`, we construct an `M`-generic `G` with `p ∈ G` and prove:
    - `TruthLemma`: `Realize (M[G]) φ (val G ∘ τ) ↔ ∃ q ∈ G, Realize M (forcesFormula φ) (q :: P :: τ)`
    - `instance : TransitiveModel (M[G])` and `instance : TransitiveSubmodel M (M[G])`
    - `M[G]` is a `CTM` containing `M` and `G` with the same ordinals.

### Milestone 3: End-to-End Smoke Tests (Cohen + Collapse)
- **Deliverables:** `Internal/Cardinals.lean`, `Embeddings.lean`, `Preservation.lean`, `Soundness.lean`, `Examples/Cohen.lean`, `Examples/Collapse.lean`.
- **Done looks like:**
  - `exists_extension_not_CH (M : CTM) : ∃ G, ... ∧ ¬ CH_in (M[G])` (via Cohen forcing + $\Delta$-system lemma + ccc cardinal preservation).
  - `exists_extension_CH (M : CTM) : ∃ G, ... ∧ CH_in (M[G])` (via $\sigma$-closed collapse forcing + no new reals).
  - Syntactic independence (`¬ Provable ZFC CH_sentence` and `¬ Provable ZFC (not CH_sentence)`) via `Soundness.lean`.
  - Clean `lake build --wfail` and `lake lint` on the forcing modules.

### Subsequent Demand-Driven Extensions (Tiers 2–3)
Once Milestone 3 compiles, we accrete modules strictly as needed by Halbeisen / Hausdorff compacta / Polish spaces:
- **Tier 2 (ccc & Finite-Support Iterations):** Two-step iteration $\mathbb{P} * \dot{\mathbb{Q}}$, finite-support iterations, Solovay–Tennenbaum (FS iteration of ccc is ccc), bookkeeping, $\operatorname{Con}(\mathrm{MA} + \neg\mathrm{CH})$, $\operatorname{Con}(\mathfrak{p} = \mathfrak{c} = \aleph_2)$, $\operatorname{Con}(\mathrm{SH})$, random & Hechler forcing, basic cardinal-invariant separations.
- **Compacta Layer:** Boolean algebras & Stone spaces inside `TransitiveModel M`, ccc forcing of Boolean algebras/compacta.
- **Tier 3A (Tree Forcings & Axiom A):** Fusion lemmas, Sacks / Silver / Miller / Mathias / Laver forcing, Baumgartner’s Axiom A and its preservation under countable-support iterations, Ramsey ultrafilters (Halbeisen Ch. 23–27).
- **Tier 3B ($H(\theta)$ & Proper Forcing):** Coded formulas + set-satisfaction `sats A φ env`, $H(\theta)^M$, Lévy Reflection, countable elementary submodels $N \prec H(\theta)^M$, Shelah’s Proper Forcing preservation, $\operatorname{Con}(\mathrm{OCA})$, $\operatorname{Con}(\mathrm{PFA})$ (over a supercompact cardinal in `M`), models as side conditions.
- **DST Layer:** Borel codes on $\omega^\omega$/$2^\omega$, $\Pi^1_1$- and Shoenfield $\Sigma^1_2$-absoluteness, Lévy collapse $\operatorname{Col}(\omega, <\kappa)$ and Solovay’s model.

---

## 8. Confirmed Decisions

1. **Directory placement:** Directly in the main library under `lean/TopologyByExample/Forcing/`, aiming to merge this branch only after Milestone 3 is complete.
2. **`Soundness.lean`:** Included in Milestone 3, giving syntactic independence (`¬ ZFC ⊢ CH` and `¬ ZFC ⊢ ¬CH`) alongside the model-level forcing theorems.
3. **Poset orientation:** Kunen/Halbeisen convention (`p ≤ q` means "`p` is stronger than `q`", with `1` as the weakest/top condition).

---

This note was written by Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
The clarification about Collection and Replacement was written by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
