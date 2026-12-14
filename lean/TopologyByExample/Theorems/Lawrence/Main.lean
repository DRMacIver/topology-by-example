/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Lawrence.Closed

/-!
# The box product of `ω₁` copies of `ω + 1` is not normal

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). It completes the proof of Lawrence's theorem that the box product of `ω₁`
copies of `ω + 1` is not normal, and of his corollary that, if `2 ^ ℵ₁ = 𝔠`, the subspace of the
functions with countable support is not normal either.

The argument is parametrised by a family `P` of subsets of `ω₁` and a coding map
`B : Set ω₁ → (Idx → ℕ)` subject to two hypotheses: (Pig) for every `e : ω₁ → ℕ` some
`{β | e β ≤ m}` contains a member of `P`, and (Code) every code `k` is `B v` for some member `v` of
`P` inside any given member of `P`.

* `SuccData`, `succChoice`, `csucc` and `le_pt_csucc` (D1): every node `c` and neighbourhood code
  `e` give a successor of `c` whose new finite coordinates dominate `e`.
* `Subordinate` and `exists_isEnd_subordinate` (D2): with the successors chosen as a function of
  the points, some end is subordinate (each of its levels is the chosen successor of the
  previous one).
* `exists_update_mem_nbhd` (D3): a subordinate end and any neighbourhood of its point give a
  node and a point, differing from the point of the end in one coordinate, in both the
  neighbourhood and the chosen neighbourhood of the point of the node.
* `not_normalSpace_of_subset` (D4): a subspace of the box product `Idx → ℕ∞` containing the
  points of the nodes and the ends, and closed under changing one coordinate from `⊤` to a finite
  value, is not normal.
* `not_normalSpace_box_idx` and `not_normalSpace_countableSupport_idx` (E2): the two instances.
* `not_normalSpace_box_omegaPlusOne` and `not_normalSpace_sigma_box_omegaPlusOne` (E3): the
  statements for the box product of `ω₁` copies of `OnePoint ℕ`, and its `Σ`-product.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lawrence

open Order Set Topology
open OmegaOne (toOrd)
open BoxProduct (boxTopology nbhd exists_nbhd_subset)
open scoped Ordinal

/-- The box topology on `Idx → ℕ∞`. -/
local notation "𝒯" => boxTopology fun _ : Idx => ℕ∞

/-! ### D1: the chosen successors -/

variable (P : Set (Set OmegaOne)) (B : Set OmegaOne → Idx → ℕ)

/-- The data `(m, v)` of a successor of a node of height `γ` for the neighbourhood code `e`:
`v ∈ P`, `m` dominates `e` at position `γ` of row `0` and at the columns `b ∈ v` of row `γ`, and
`B v = e`. -/
structure SuccData (γ : Ordinal.{0}) (e : Idx → ℕ) (m : ℕ) (v : Set OmegaOne) : Prop where
  /-- The column set lies in `P`. -/
  mem : v ∈ P
  /-- `m` dominates `e` at position `γ` of row `0`. -/
  le_inl : ∀ x, toOrd x = γ → e (.inl x) ≤ m
  /-- `m` dominates `e` at the columns of `v` in row `γ`. -/
  le_inr : ∀ g b, toOrd g = γ → b ∈ v → e (.inr (g, b)) ≤ m
  /-- The column set codes `e`. -/
  B_eq : B v = e

/-- **D1**: successor data exist, by (Pig) and (Code). -/
theorem exists_succData (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (γ : Ordinal.{0})
    (e : Idx → ℕ) : ∃ m v, SuccData P B γ e m v := by
  by_cases hg : ∃ g : OmegaOne, toOrd g = γ
  · obtain ⟨g, hg⟩ := hg
    obtain ⟨m₀, w, hw, hwm⟩ := hPig fun b => e (.inr (g, b))
    obtain ⟨v, hv, hvw, hB⟩ := hCode w hw e
    refine ⟨max m₀ (e (.inl g)), v, hv, fun x hx => ?_, fun g' b hg' hb => ?_, hB⟩
    · rw [OmegaOne.toOrd_injective (hx.trans hg.symm)]
      exact le_max_right _ _
    · rw [OmegaOne.toOrd_injective (hg'.trans hg.symm)]
      exact (hwm (hvw hb)).trans (le_max_left _ _)
  · obtain ⟨m₀, w, hw, -⟩ := hPig fun _ => 0
    obtain ⟨v, hv, -, hB⟩ := hCode w hw e
    exact ⟨0, v, hv, fun x hx => absurd ⟨x, hx⟩ hg, fun g _ hg' _ => absurd ⟨g, hg'⟩ hg, hB⟩

/-- The chosen successor data for height `γ` and neighbourhood code `e`. -/
def succChoice (γ : Ordinal.{0}) (e : Idx → ℕ) : ℕ × Set OmegaOne :=
  Classical.epsilon fun p : ℕ × Set OmegaOne => SuccData P B γ e p.1 p.2

/-- The chosen successor data satisfy `SuccData`. -/
theorem succChoice_spec (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (γ : Ordinal.{0})
    (e : Idx → ℕ) : SuccData P B γ e (succChoice P B γ e).1 (succChoice P B γ e).2 := by
  obtain ⟨m, v, h⟩ := exists_succData P B hPig hCode γ e
  exact Classical.epsilon_spec (p := fun p : ℕ × Set OmegaOne => SuccData P B γ e p.1 p.2)
    ⟨(m, v), h⟩

variable (E : (Idx → ℕ∞) → Idx → ℕ)

/-- The chosen successor of a code `c`, for the neighbourhood code `E (pt B c)` of its point. -/
def csucc (c : Code) : Code :=
  c.succ (succChoice P B c.γ (E (pt B c))).1 (succChoice P B c.γ (E (pt B c))).2

variable {P B E}
variable {c d : Code} {ε : Ordinal.{0}}

/-- The height of the chosen successor. -/
theorem csucc_γ (c : Code) : (csucc P B E c).γ = c.γ + ω := rfl

/-- The column set of the chosen successor at the new level. -/
theorem csucc_u_self (c : Code) :
    (csucc P B E c).u c.γ = (succChoice P B c.γ (E (pt B c))).2 :=
  Code.succ_u_self _ _ _

/-- A code lies below its chosen successor. -/
theorem le_csucc (c : Code) : c.Le (csucc P B E c) := c.le_succ _ _

/-- The chosen successor of a node is a node. -/
theorem csucc_isNode (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsNode P) :
    (csucc P B E c).IsNode P :=
  hc.succ _ (succChoice_spec P B hPig hCode _ _).mem

/-- **D1**: if `c` is a node and `(m, v)` are successor data for `e`, every coordinate where
`pt B c` is `⊤` and `pt B (c.succ m v)` is finite has value at least `e`. -/
theorem SuccData.le_pt_succ {e : Idx → ℕ} {m : ℕ} {v : Set OmegaOne} (hc : c.IsNode P)
    (hd : SuccData P B c.γ e m v) {i : Idx} (htop : pt B c i = ⊤)
    (hne : pt B (c.succ m v) i ≠ ⊤) : (e i : ℕ∞) ≤ pt B (c.succ m v) i := by
  rcases pt_succ_cases (B := B) (n := m) (v := v) hc i with h | ⟨x, rfl, -, h⟩ |
    ⟨-, ⟨x, rfl, hx, h⟩ | ⟨x, j, rfl, hx, h⟩ | ⟨g, b, rfl, hg, hb, h⟩⟩
  · exact absurd (h.trans htop) hne
  · rw [h, htop, top_add] at hne
    exact absurd rfl hne
  · rw [h, Nat.cast_le]
    exact (hd.le_inl x hx).trans (le_M c _ m)
  · rw [h, Nat.cast_le, ← hd.B_eq]
    exact le_max_right _ _
  · rw [h, Nat.cast_le]
    exact (hd.le_inr g b hg hb).trans (le_M c _ m)

/-- **D1** for the chosen successor: every coordinate where `pt B c` is `⊤` and
`pt B (csucc P B E c)` is finite has value at least `E (pt B c)`. -/
theorem le_pt_csucc (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsNode P) {i : Idx}
    (htop : pt B c i = ⊤) (hne : pt B (csucc P B E c) i ≠ ⊤) :
    (E (pt B c) i : ℕ∞) ≤ pt B (csucc P B E c) i :=
  (succChoice_spec P B hPig hCode _ _).le_pt_succ hc htop hne

/-! ### Invariance of the chosen successor -/

/-- A limit below `γ + ω` other than `γ` is below `γ`. -/
theorem lt_of_mem_Lim_add_omega0 {γ : Ordinal.{0}} (hε : ε ∈ Lim (γ + ω)) (hne : ε ≠ γ) :
    ε < γ :=
  lt_of_not_ge fun hle => (add_omega0_le_of_lt hε.1 (hle.lt_of_ne hne.symm)).not_gt hε.2

/-- Successors of equivalent codes with the same data are equivalent. -/
theorem Code.Equiv.succ (h : c.Equiv d) (n : ℕ) (v : Set OmegaOne) :
    (c.succ n v).Equiv (d.succ n v) := by
  have hγ := h.γ_eq
  refine Code.equiv_of_eqOn (by rw [Code.succ_γ, Code.succ_γ, hγ]) (fun ε hε => ?_)
    (fun ε hε => ?_)
  · simp only [Code.succ_r, succFun]
    rcases eq_or_ne ε c.γ with rfl | hne
    · rw [Function.update_self, ← hγ, Function.update_self]
      exact congrFun (sigma_congr h.le.r_eqOn) n
    · rw [Function.update_of_ne hne, Function.update_of_ne (hγ ▸ hne)]
      exact h.le.r_eqOn ⟨hε.1, lt_of_mem_Lim_add_omega0 hε hne⟩
  · simp only [Code.succ_u]
    rcases eq_or_ne ε c.γ with rfl | hne
    · rw [Function.update_self, ← hγ, Function.update_self]
    · rw [Function.update_of_ne hne, Function.update_of_ne (hγ ▸ hne)]
      exact h.le.u_eqOn ⟨hε.1, lt_of_mem_Lim_add_omega0 hε hne⟩

/-- The chosen successor is invariant under `≈` (it depends only on the height and the
point). -/
theorem csucc_congr (h : c.Equiv d) : (csucc P B E c).Equiv (csucc P B E d) := by
  unfold csucc
  rw [← h.γ_eq, h.pt_eq (B := B)]
  exact h.succ _ _

/-! ### D2: a subordinate end -/

variable (P B E) in
/-- A code is subordinate if each of its levels `ε + ω` is the chosen successor of the level
`ε`: `c|(ε + ω) ≈ csucc (c|ε)` for every `ε ∈ Lim γ_c`. -/
def Subordinate (c : Code) : Prop :=
  ∀ ε ∈ Lim c.γ, (c.restrict (ε + ω)).Equiv (csucc P B E (c.restrict ε))

/-- The root is subordinate. -/
theorem subordinate_rootCode : Subordinate P B E rootCode := fun ε hε => by
  rw [show rootCode.γ = ω from rfl, Lim_omega0] at hε
  exact absurd hε (notMem_empty ε)

/-- The chosen successor of a subordinate node is subordinate. -/
theorem subordinate_csucc (hc : c.IsNode P) (hs : Subordinate P B E c) :
    Subordinate P B E (csucc P B E c) := by
  intro ε hε
  have hle : c.Le (csucc P B E c) := le_csucc c
  rw [csucc_γ, Lim_add_omega0 hc.isSuccLimit] at hε
  rcases hε with rfl | hε
  · exact (csucc_congr (c.succ_restrict_equiv _ _)).symm
  · have hε' : ε + ω ≤ c.γ := add_omega0_le_of_lt hc.isSuccLimit hε.2
    exact (hle.restrict hε').symm.trans ((hs ε hε).trans (csucc_congr (hle.restrict hε.2.le)))

/-- Two subordinate precodes are comparable. -/
theorem Subordinate.le_or_le (hc : c.IsPrecode P) (hd : d.IsPrecode P)
    (hsc : Subordinate P B E c) (hsd : Subordinate P B E d) : c.Le d ∨ d.Le c := by
  by_contra hcd
  obtain ⟨ε, hε, hne, -, heq, -⟩ := Code.exists_least_disagreement hc hd hcd
  have h1 : (c.restrict (ε + ω)).Equiv (d.restrict (ε + ω)) :=
    (hsc ε (Lim_mono (min_le_left _ _) hε)).trans
      ((csucc_congr heq).trans (hsd ε (Lim_mono (min_le_right _ _) hε)).symm)
  have hmem : ε ∈ Lim (c.restrict (ε + ω)).γ :=
    ⟨hε.1, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
  rcases hne with h | h
  · exact h (h1.le.r_eqOn hmem)
  · exact h (h1.le.u_eqOn hmem)

variable (E) in
/-- **D2** (Lawrence's Theorem 7, existence half): there is a subordinate end. -/
theorem exists_isEnd_subordinate (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) :
    ∃ c : Code, c.IsEnd P ∧ Subordinate P B E c := by
  let S : Set Code := {c | c.IsNode P ∧ Subordinate P B E c}
  have hP : ∀ c ∈ S, c.IsPrecode P := fun c hc => hc.1.toIsPrecode
  have hC : ∀ c ∈ S, ∀ d ∈ S, c.Le d ∨ d.Le c := fun c hc d hd =>
    Subordinate.le_or_le hc.1.toIsPrecode hd.1.toIsPrecode hc.2 hd.2
  have hroot : rootCode ∈ S := ⟨rootCode_isNode P, subordinate_rootCode⟩
  have hcS := isPrecode_chainSup hP hC ⟨_, hroot⟩
  have hsub : Subordinate P B E (chainSup S) := by
    intro ε hε
    obtain ⟨c, hcS', hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
    have hle := le_chainSup hP hC hcS'
    have hε' : ε + ω ≤ c.γ := add_omega0_le_of_lt hcS'.1.isSuccLimit hεc.2
    exact (hle.restrict hε').symm.trans
      ((hcS'.2 ε hεc).trans (csucc_congr (hle.restrict hεc.2.le)))
  refine ⟨chainSup S, ?_, hsub⟩
  rcases hcS.isNode_or_isEnd with hn | he
  · have hmem : csucc P B E (chainSup S) ∈ S :=
      ⟨csucc_isNode hPig hCode hn, subordinate_csucc hn hsub⟩
    exact absurd (γ_le_chainSup hP hmem) (not_le.2 (lt_add_of_pos_right _ Ordinal.omega0_pos))
  · exact he

/-! ### D3: the key point -/

/-- A limit `δ ≤ β` is at most the block of `β`. -/
theorem le_block {δ β : Ordinal.{0}} (hδ : IsSuccLimit δ) (h : δ ≤ β) : δ ≤ block β := by
  by_contra hlt
  rw [not_le] at hlt
  have h2 : β < block β + ω := Ordinal.lt_mul_div_add β Ordinal.omega0_ne_zero
  exact absurd (h2.trans_le ((add_omega0_le_of_lt hδ hlt).trans h)) (lt_irrefl β)

/-- The base value at a position with nonzero block is at least `M_{c|ε}(x, n_ε)`, where `ε` is
the block. -/
theorem M_le_base {x : OmegaOne} (h0 : block (toOrd x) ≠ 0) :
    M B (c.restrict (block (toOrd x))) (.inl x) (idx c.r (block (toOrd x))) ≤ base B c x := by
  unfold base
  rw [ite_eq_right h0]
  split_ifs
  · exact le_rfl
  · exact le_max_left _ _

/-- The base value is at most `pt` on row `0` below the height. -/
theorem base_le_pt {x : OmegaOne} (hx : toOrd x < c.γ) : (base B c x : ℕ∞) ≤ pt B c (.inl x) := by
  rw [pt_inl_of_lt hx]
  exact le_self_add

/-- **A5(d)** with **B3(f)**: for a precode `c` with infinite fibre over `l`, an element `γ'` of
the fibre and `ε ∈ Lim γ_c` above it, `B (u γ') ≤ M_{c|ε}(·, n_ε)`. -/
theorem B_le_M_of_mem_fib (hc : c.IsPrecode P) {l γ' : Ordinal.{0}}
    (hl : (fib c.r c.γ l).Infinite) (hγ' : γ' ∈ fib c.r c.γ l) (hε : ε ∈ Lim c.γ)
    (hlt : γ' < ε) (i : Idx) : B (c.u γ') i ≤ M B (c.restrict ε) i (idx c.r ε) := by
  have hlγ' : l < γ' := hγ'.2 ▸ hc.precode.lt γ' hγ'.1
  refine B_le_M (c := c.restrict ε) (hc.precode.finiteFibres_of_mem ε hε) ⟨hγ'.1.1, hlt⟩ ?_
  change c.r γ' ∈ Delta c.r ε (idx c.r ε)
  rw [hγ'.2]
  exact hc.precode.mem_Delta_idx hl hε (hlγ'.trans hlt)

/-- **D3** (Lawrence's Theorem 7, reduced to one level): for a subordinate end `c` and any
neighbourhood code `e`, there are a node `d` and a point, obtained from `pt B c` by changing one
coordinate from `⊤` to a finite value, that lies in the basic neighbourhood of `pt B c` with code
`e` and in that of `pt B d` with code `E (pt B d)`. -/
theorem exists_update_mem_nbhd (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsEnd P)
    (hs : Subordinate P B E c) (e : Idx → ℕ) :
    ∃ d : Code, d.IsNode P ∧ ∃ i : Idx, ∃ n : ℕ, pt B c i = ⊤ ∧
      Function.update (pt B c) i (n : ℕ∞) ∈ nbhd (pt B c) e ∩ nbhd (pt B d) (E (pt B d)) := by
  have hp := hc.toIsPrecode
  obtain ⟨l, hl⟩ := hc.exists_infinite
  obtain ⟨g, hg⟩ := exists_toOrd_eq ((hp.precode.lt_of_infinite hl).trans hp.lt_omega_one)
  obtain ⟨γ', hγ', hN⟩ := hp.precode.exists_le_ncard hl (e (.inl g))
  have hdn : (c.restrict γ').IsNode P := hp.restrict hγ'.1
  have hle : (c.restrict γ').Le c := Code.restrict_le hγ'.1.2.le
  have hlγ' : l < γ' := hγ'.2 ▸ hp.precode.lt γ' hγ'.1
  have hgγ' : toOrd g < γ' := hg ▸ hlγ'
  have hfin : pt B (c.restrict γ') (.inl g) ≠ ⊤ := pt_inl_ne_top hdn hgγ'
  have htop : pt B c (.inl g) = ⊤ := pt_inl_eq_top_of_infinite hl hg
  have hn : ((pt B (c.restrict γ') (.inl g)).toNat : ℕ∞) = pt B (c.restrict γ') (.inl g) :=
    ENat.natCast_toNat hfin
  -- The data of the level `γ'`.
  have hsγ' := hs γ' hγ'.1
  have hγ'ω : γ' + ω ≤ c.γ := (hp.precode.add_omega0_lt hl hγ'.1).le
  have hsl : (csucc P B E (c.restrict γ')).Le c := hsγ'.symm.le.trans (Code.restrict_le hγ'ω)
  have hBE : B (c.u γ') = E (pt B (c.restrict γ')) := by
    have hu : c.u γ' = (csucc P B E (c.restrict γ')).u γ' :=
      hsγ'.le.u_eqOn ⟨hγ'.1.1, lt_add_of_pos_right _ Ordinal.omega0_pos⟩
    have hv := csucc_u_self (P := P) (B := B) (E := E) (c.restrict γ')
    rw [Code.restrict_γ] at hv
    rw [hu, hv]
    exact (succChoice_spec P B hPig hCode _ _).B_eq
  have hgt : ∀ ε ∈ Lim c.γ, γ' < ε → ∀ i,
      E (pt B (c.restrict γ')) i ≤ M B (c.restrict ε) i (idx c.r ε) := fun ε hε hlt i => by
    rw [← hBE]
    exact B_le_M_of_mem_fib hp hl hγ' hε hlt i
  have hcs := csucc_isNode (E := E) hPig hCode hdn
  -- Off the support of `pt B (c|γ')`, the finite values of `pt B c` dominate `E`.
  have key : ∀ i, pt B (c.restrict γ') i = ⊤ → pt B c i ≠ ⊤ →
      (E (pt B (c.restrict γ')) i : ℕ∞) ≤ pt B c i := by
    rintro (y | ⟨a, b⟩) hdi hci
    · have hyc : toOrd y < c.γ := by
        by_contra hy
        exact hci (pt_inl_eq_top (not_lt.1 hy))
      have hyγ' : γ' ≤ toOrd y := by
        by_contra hy
        exact pt_inl_ne_top hdn (not_le.1 hy) hdi
      by_cases hyω : toOrd y < γ' + ω
      · exact (le_pt_csucc hPig hCode hdn hdi (pt_inl_ne_top hcs hyω)).trans (hsl.pt_inl_le hyω)
      · have hb : γ' + ω ≤ block (toOrd y) :=
          le_block (Ordinal.isSuccLimit_add γ' Ordinal.isSuccLimit_omega0) (not_lt.1 hyω)
        have hlt : γ' < block (toOrd y) := (lt_add_of_pos_right _ Ordinal.omega0_pos).trans_le hb
        have hb0 : block (toOrd y) ≠ 0 := (hγ'.1.1.pos.trans hlt).ne'
        calc (E (pt B (c.restrict γ')) (.inl y) : ℕ∞)
            ≤ (M B (c.restrict (block (toOrd y))) (.inl y) (idx c.r (block (toOrd y))) : ℕ∞) :=
              Nat.cast_le.2 (hgt _ (block_mem_Lim hyc hb0) hlt _)
          _ ≤ base B c y := Nat.cast_le.2 (M_le_base hb0)
          _ ≤ pt B c (.inl y) := base_le_pt hyc
    · have ha : toOrd a ∈ Lim c.γ ∧ b ∈ c.u (toOrd a) := by
        by_contra ha
        exact hci (pt_inr_eq_top ha)
      have haγ' : γ' ≤ toOrd a := by
        by_contra ha'
        exact hci ((hle.pt_inr_eq ⟨ha.1.1, not_le.1 ha'⟩ b).trans hdi)
      rcases haγ'.eq_or_lt with heq | hlt
      · have hmem : toOrd a ∈ Lim (csucc P B E (c.restrict γ')).γ :=
          ⟨ha.1.1, heq ▸ lt_add_of_pos_right _ Ordinal.omega0_pos⟩
        rw [hsl.pt_inr_eq hmem b] at hci ⊢
        exact le_pt_csucc hPig hCode hdn hdi hci
      · rw [pt_inr_of_mem ha.1 ha.2]
        exact Nat.cast_le.2 (hgt _ ha.1 hlt _)
  refine ⟨c.restrict γ', hdn, .inl g, (pt B (c.restrict γ') (.inl g)).toNat, htop, ?_, ?_⟩
  · intro i
    rcases eq_or_ne i (.inl g) with rfl | hi
    · rw [Function.update_self]
      refine ⟨fun h' => absurd htop h', fun _ => ?_⟩
      rw [hn, pt_inl_of_lt hgγ', hg]
      calc (e (.inl g) : ℕ∞) ≤ ((fib c.r γ' l).ncard : ℕ∞) := Nat.cast_le.2 hN
        _ = (fib c.r γ' l).encard := (hdn.finiteFibres l).cast_ncard_eq
        _ ≤ _ := le_add_self
    · rw [Function.update_of_ne hi]
      exact ⟨fun _ => rfl, fun h' => by rw [h']; exact le_top⟩
  · intro i
    rcases eq_or_ne i (.inl g) with rfl | hi
    · rw [Function.update_self]
      exact ⟨fun _ => hn, fun h' => absurd h' hfin⟩
    rw [Function.update_of_ne hi]
    refine ⟨fun hdi => ?_, fun hdi => ?_⟩
    · rcases i with y | ⟨a, b⟩
      · have hy : toOrd y < γ' := by
          by_contra hy
          exact hdi (pt_inl_eq_top (not_lt.1 hy))
        have hyl : toOrd y ≠ l := fun h' =>
          hi (by rw [OmegaOne.toOrd_injective (h'.trans hg.symm)])
        have h0 := hp.precode.setOf_eq_empty hl hγ' hy hyl
        rw [hle.pt_inl_eq_add hy]
        change pt B (c.restrict γ') (.inl y) + {ε ∈ Lim c.γ | γ' ≤ ε ∧ c.r ε = toOrd y}.encard = _
        rw [h0, encard_empty, add_zero]
      · have ha : toOrd a ∈ Lim γ' := by
          by_contra ha
          exact hdi (pt_inr_eq_top_of_notMem ha b)
        exact hle.pt_inr_eq ha b
    · by_cases hci : pt B c i = ⊤
      · rw [hci]
        exact le_top
      · exact key i hdi hci

/-! ### D4: failure of normality -/

variable (P B) in
/-- **D4** (Lawrence's Main Theorem, non-normality): under (Pig) and (Code), a subspace `Z` of the
box product `Idx → ℕ∞` that contains the points of the nodes and of the ends, and is closed under
changing one coordinate from `⊤` to a finite value, is not normal. -/
theorem not_normalSpace_of_subset (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (Z : Set (Idx → ℕ∞))
    (hT : nodePoints P B ⊆ Z) (hT' : endPoints P B ⊆ Z)
    (hupd : ∀ x ∈ Z, ∀ i, x i = ⊤ → ∀ n : ℕ, Function.update x i (n : ℕ∞) ∈ Z) :
    ¬ @NormalSpace Z (TopologicalSpace.induced Subtype.val 𝒯) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  have hA : IsClosed (Subtype.val ⁻¹' nodePoints P B : Set Z) :=
    isClosed_nodePoints.preimage continuous_subtypeVal
  have hB : IsClosed (Subtype.val ⁻¹' closure (endPoints P B) : Set Z) :=
    isClosed_closure.preimage continuous_subtypeVal
  have hAB : Disjoint (Subtype.val ⁻¹' nodePoints P B : Set Z)
      (Subtype.val ⁻¹' closure (endPoints P B)) :=
    nodePoints_disjoint_closure_endPoints.preimage _
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN.normal _ _ hA hB hAB
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV
  classical
  -- The neighbourhood codes of the points of the nodes, chosen as a function of the points.
  let E : (Idx → ℕ∞) → Idx → ℕ := fun x =>
    if hx : x ∈ U' then (exists_nbhd_subset (hU'.mem_nhds hx)).choose else 0
  have hE : ∀ x ∈ U', nbhd x (E x) ⊆ U' := fun x hx => by
    simp only [E, dite_eq_left hx]
    exact (exists_nbhd_subset (hU'.mem_nhds hx)).choose_spec
  obtain ⟨c, hc, hs⟩ := exists_isEnd_subordinate E hPig hCode
  have hcZ : pt B c ∈ Z := hT' ⟨c, hc, rfl⟩
  have hcV : pt B c ∈ V' :=
    hBV (show (⟨pt B c, hcZ⟩ : Z) ∈ Subtype.val ⁻¹' closure (endPoints P B) from
      subset_closure ⟨c, hc, rfl⟩)
  obtain ⟨e, he⟩ := exists_nbhd_subset (hV'.mem_nhds hcV)
  obtain ⟨d, hd, i, n, hi, hx₁, hx₂⟩ := exists_update_mem_nbhd hPig hCode hc hs e
  have hdZ : pt B d ∈ Z := hT ⟨d, hd, rfl⟩
  have hdU : pt B d ∈ U' :=
    hAU (show (⟨pt B d, hdZ⟩ : Z) ∈ Subtype.val ⁻¹' nodePoints P B from ⟨d, hd, rfl⟩)
  have hxZ := hupd _ hcZ i hi n
  exact Set.disjoint_left.1 hUV
    (show (⟨_, hxZ⟩ : Z) ∈ Subtype.val ⁻¹' U' from hE _ hdU hx₂) (he hx₁)

/-! ### E2: the two instances -/

variable (P B) in
/-- Under (Pig) and (Code), the box product `Idx → ℕ∞` is not normal. -/
theorem not_normalSpace_box (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) :
    ¬ @NormalSpace (Idx → ℕ∞) 𝒯 := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  exact not_normalSpace_of_subset P B hPig hCode univ (subset_univ _) (subset_univ _)
    (fun _ _ _ _ _ => mem_univ _) isClosed_univ.isClosedEmbedding_subtypeVal.normalSpace

/-- **Lawrence's theorem** on the index type `Idx` (ZFC): the box product of `ℵ₁` copies of
`ℕ∞` is not normal. -/
theorem not_normalSpace_box_idx : ¬ @NormalSpace (Idx → ℕ∞) 𝒯 := by
  obtain ⟨B, hB⟩ := coding_uncountable
  exact not_normalSpace_box Puncountable B pigeonhole_uncountable hB

/-- Changing one coordinate keeps the support countable. -/
theorem countable_setOf_update_ne_top {x : Idx → ℕ∞} (hx : {i | x i ≠ ⊤}.Countable) (j : Idx)
    (a : ℕ∞) : {i | Function.update x j a i ≠ ⊤}.Countable := by
  refine (hx.insert j).mono fun i hi => ?_
  rcases eq_or_ne i j with rfl | hne
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ?_
    change x i ≠ ⊤
    rwa [mem_ofPred_eq, Function.update_of_ne hne] at hi

/-- The points of precodes with countable column sets have countable support. -/
theorem countable_setOf_pt_ne_top_of_isPrecode {c : Code} (hc : c.IsPrecode Pinfinite) :
    {i | pt B c i ≠ ⊤}.Countable :=
  countable_setOf_pt_ne_top hc.lt_omega_one fun ε hε => (hc.mem ε hε).1

/-- **Lawrence's corollary** on the index type `Idx`: if `2 ^ ℵ₁ = 𝔠`, the subspace of the box
product of `ℵ₁` copies of `ℕ∞` consisting of the functions with countable support is not
normal. -/
theorem not_normalSpace_countableSupport_idx
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ @NormalSpace (BoxProduct.CountableSupport Idx) (BoxProduct.countableSupportTopology Idx) := by
  obtain ⟨B, hB⟩ := coding_infinite h
  exact not_normalSpace_of_subset Pinfinite B pigeonhole_infinite hB
    {x | {i | x i ≠ ⊤}.Countable}
    (fun _ ⟨_, hc, hx⟩ => hx ▸ countable_setOf_pt_ne_top_of_isPrecode hc.toIsPrecode)
    (fun _ ⟨_, hc, hx⟩ => hx ▸ countable_setOf_pt_ne_top_of_isPrecode hc.toIsPrecode)
    fun _ hx j _ n => countable_setOf_update_ne_top hx j n

/-! ### E3: transport to `ω₁` copies of `OnePoint ℕ` -/

/-- If `ℵ₁ ≤ #J`, the box product of `J` copies of `OnePoint ℕ` is not normal. -/
theorem not_normalSpace_box_of_aleph_one_le {J : Type} (hJ : Cardinal.aleph 1 ≤ Cardinal.mk J) :
    ¬ @NormalSpace (J → OnePoint ℕ) (boxTopology fun _ : J => OnePoint ℕ) := by
  rw [← mk_idx] at hJ
  obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.1 hJ
  let : TopologicalSpace (J → OnePoint ℕ) := boxTopology fun _ : J => OnePoint ℕ
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  exact not_normalSpace_box_idx (BoxProduct.isClosedEmbedding_transport φ.injective).normalSpace

/-- If `2 ^ ℵ₁ = 𝔠` and `ℵ₁ ≤ #J`, the subspace of the box product of `J` copies of
`OnePoint ℕ` consisting of the functions with countable support is not normal. -/
theorem not_normalSpace_sigma_box_of_aleph_one_le
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) {J : Type}
    (hJ : Cardinal.aleph 1 ≤ Cardinal.mk J) :
    ¬ @NormalSpace {f : J → OnePoint ℕ // {j | f j ≠ OnePoint.infty}.Countable}
      (TopologicalSpace.induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)) := by
  rw [← mk_idx] at hJ
  obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.1 hJ
  let : TopologicalSpace {f : J → OnePoint ℕ // {j | f j ≠ OnePoint.infty}.Countable} :=
    TopologicalSpace.induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)
  let : TopologicalSpace (BoxProduct.CountableSupport Idx) :=
    BoxProduct.countableSupportTopology Idx
  intro hN
  exact not_normalSpace_countableSupport_idx h
    (BoxProduct.isClosedEmbedding_sigmaTransport φ.injective).normalSpace

/-- **Lawrence's theorem** (ZFC): the box product of `ω₁` copies of `ω + 1` is not normal. -/
theorem not_normalSpace_box_omegaPlusOne :
    ¬ @NormalSpace (OmegaOne → OnePoint ℕ) (boxTopology fun _ : OmegaOne => OnePoint ℕ) :=
  not_normalSpace_box_of_aleph_one_le mk_omegaOne.ge

/-- **Lawrence's corollary**: if `2 ^ ℵ₁ = 𝔠`, the `Σ`-product of `ω₁` copies of `ω + 1` (the
functions with countable support, as a subspace of the box product) is not normal. -/
theorem not_normalSpace_sigma_box_omegaPlusOne
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ @NormalSpace {f : OmegaOne → OnePoint ℕ // {α | f α ≠ OnePoint.infty}.Countable}
      (TopologicalSpace.induced Subtype.val (boxTopology fun _ : OmegaOne => OnePoint ℕ)) :=
  not_normalSpace_sigma_box_of_aleph_one_le h mk_omegaOne.ge

end TopologyByExample.Lawrence
