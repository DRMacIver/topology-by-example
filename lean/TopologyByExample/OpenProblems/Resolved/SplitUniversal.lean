/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.OpenProblems.Resolved.SplitInterval
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof

/-!
# A universal open set for the interval split at an entangled set

The open subsets of the split interval are made into a space by recording, for every open set, the
pairs of members of a countable dense set of reals bounding an interval whose preimage lies in the
set, and the positions of the ends of the set at split points. An end whose right half lies in the
set may only move to the left in a neighbourhood, and an end whose left half lies in the set may
only move to the right. With this topology the membership relation is open.

If the split points form an entangled set, this space of open sets is hereditarily Lindelöf: a
right-separated sequence of length `ω₁` would yield uncountably many finite tuples of ends no later
one of which has moved in the permitted directions from an earlier one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Resolved.SplitUniversal

open SorgenfreyLine (toReal)

variable {e : OmegaOne → ℝ} (he : ∀ ξ, e ξ ∈ Ioo (0 : ℝ) 1) (hi : Function.Injective e)

/-- The open subsets of the split interval, as the points of the parameter space. -/
@[nolint unusedArguments]
def Par (_ : ∀ ξ, e ξ ∈ Ioo (0 : ℝ) 1) (_ : Function.Injective e) : Type :=
  {U : Set (Split e) // IsOpen U}

open Classical in
/-- The position of the `n`-th left end, with the sign changed; the value `-2` if there is none. -/
def lv (U : Set (Split e)) (n : ℕ) : ℝ :=
  if h : ∃ ξ, LeftEnd he hi U ξ n then -e h.choose else -2

open Classical in
/-- The position of the `n`-th right end; the value `-2` if there is none. -/
def rv (U : Set (Split e)) (n : ℕ) : ℝ :=
  if h : ∃ ξ, RightEnd he hi U ξ n then e h.choose else -2

open Classical in
/-- Whether the preimage of the interval between two members of the dense sequence lies in the
set. -/
def bit (U : Set (Split e)) (p : ℕ × ℕ) : Bool := decide (pos ⁻¹' Ioo (den p.1) (den p.2) ⊆ U)

/-- All data recorded for an open set. -/
def code (U : Par he hi) : (ℕ × ℕ → Bool) × (ℕ → ℝₗ) × (ℕ → ℝₗ) :=
  (bit U.val, fun n ↦ toReal.symm (lv he hi U.val n), fun n ↦ toReal.symm (rv he hi U.val n))

instance : TopologicalSpace (Par he hi) := induced (code he hi) inferInstance

theorem isInducing_code : IsInducing (code he hi) := ⟨rfl⟩

variable {he hi}

theorem lv_eq {U : Set (Split e)} {ξ : OmegaOne} {n : ℕ} (h : LeftEnd he hi U ξ n) :
    lv he hi U n = -e ξ := by
  have hex : ∃ ξ, LeftEnd he hi U ξ n := ⟨ξ, h⟩
  rw [lv, dite_eq_left hex, hex.choose_spec.unique h]

theorem rv_eq {U : Set (Split e)} {ξ : OmegaOne} {n : ℕ} (h : RightEnd he hi U ξ n) :
    rv he hi U n = e ξ := by
  have hex : ∃ ξ, RightEnd he hi U ξ n := ⟨ξ, h⟩
  rw [rv, dite_eq_left hex, hex.choose_spec.unique h]

theorem lv_of_not {U : Set (Split e)} {n : ℕ} (h : ¬∃ ξ, LeftEnd he hi U ξ n) :
    lv he hi U n = -2 := by rw [lv, dite_eq_right h]

theorem rv_of_not {U : Set (Split e)} {n : ℕ} (h : ¬∃ ξ, RightEnd he hi U ξ n) :
    rv he hi U n = -2 := by rw [rv, dite_eq_right h]

/-- A left end at `ξ` or further to the left puts the points right of `ξ` in the set. -/
theorem rightPart_subset {U : Set (Split e)} {ξ : OmegaOne} {n : ℕ}
    (h : -e ξ ≤ lv he hi U n) : rightPart ξ (den n) ⊆ U := by
  by_cases hex : ∃ η, LeftEnd he hi U η n
  · obtain ⟨η, hη⟩ := hex
    rw [lv_eq hη] at h
    refine fun x hx ↦ hη.2.1.2 ⟨?_, hx.2⟩
    rcases lt_or_eq_of_le (neg_le_neg_iff.1 h) with hlt | heq
    · exact side_of_gt (hlt.trans_le (le_pos_of_side hx.1))
    · rw [hi heq]
      exact hx.1
  · rw [lv_of_not hex] at h
    linarith [(he ξ).2]

/-- A right end at `ξ` or further to the right puts the points left of `ξ` in the set. -/
theorem leftPart_subset {U : Set (Split e)} {ξ : OmegaOne} {n : ℕ}
    (h : e ξ ≤ rv he hi U n) : leftPart ξ (den n) ⊆ U := by
  by_cases hex : ∃ η, RightEnd he hi U η n
  · obtain ⟨η, hη⟩ := hex
    rw [rv_eq hη] at h
    refine fun x hx ↦ hη.2.1.2 ⟨?_, hx.2⟩
    rcases lt_or_eq_of_le h with hlt | heq
    · exact side_of_lt ((pos_le_of_side hx.1).trans_lt hlt)
    · rw [← hi heq]
      exact hx.1
  · rw [rv_of_not hex] at h
    linarith [(he ξ).1]

theorem bit_eq_true {U : Set (Split e)} {p : ℕ × ℕ} :
    bit U p = true ↔ pos ⁻¹' Ioo (den p.1) (den p.2) ⊆ U := by simp [bit]

/-- The recorded data determine the open set. -/
theorem code_injective : Function.Injective (code he hi) := by
  have key {U V : Par he hi} (h : code he hi U = code he hi V) : U.val ⊆ V.val := by
    have h₁ (p : ℕ × ℕ) : bit U.val p = bit V.val p := congrFun (congrArg Prod.fst h) p
    have h₂ (n : ℕ) : lv he hi U.val n = lv he hi V.val n :=
      toReal.symm.injective (congrFun (congrArg (fun c ↦ c.2.1) h) n)
    have h₃ (n : ℕ) : rv he hi U.val n = rv he hi V.val n :=
      toReal.symm.injective (congrFun (congrArg (fun c ↦ c.2.2) h) n)
    intro x hx
    rcases mem_cases he hi U.property hx with ⟨i, j, hx, hs⟩ | ⟨ξ, n, hl, hx⟩ | ⟨ξ, n, hr, hx⟩
    · exact bit_eq_true.1 ((h₁ (i, j)).symm.trans (bit_eq_true.2 hs)) hx
    · exact rightPart_subset (by rw [← h₂, lv_eq hl]) hx
    · exact leftPart_subset (by rw [← h₃, rv_eq hr]) hx
  exact fun U V h ↦ Subtype.ext ((key h).antisymm (key h.symm))

instance : T2Space (Par he hi) :=
  (IsEmbedding.mk (isInducing_code he hi) code_injective).t2Space

instance : RegularSpace (Par he hi) := (isInducing_code he hi).regularSpace

/-- The membership relation between points of the split interval and open sets is open. -/
theorem isOpen_mem : IsOpen {p : Par he hi × Split e | p.2 ∈ p.1.val} := by
  have hc : Continuous (code he hi) := (isInducing_code he hi).continuous
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨U, x⟩ hx
  rcases mem_cases he hi U.property hx with ⟨i, j, hx, hs⟩ | ⟨ξ, n, hl, hx⟩ | ⟨ξ, n, hr, hx⟩
  · refine ⟨{V | bit V.val (i, j) = true} ×ˢ (pos ⁻¹' Ioo (den i) (den j)), ?_, ?_,
      bit_eq_true.2 hs, hx⟩
    · rintro ⟨V, y⟩ ⟨hV, hy⟩
      exact bit_eq_true.1 hV hy
    · refine IsOpen.prod ?_ (isOpen_Ioo.preimage continuous_pos)
      exact (isOpen_discrete {true}).preimage ((continuous_apply (i, j)).comp
        (continuous_fst.comp hc))
  · refine ⟨{V | -e ξ ≤ lv he hi V.val n} ×ˢ rightPart ξ (den n), ?_, ?_, ?_, hx⟩
    · rintro ⟨V, y⟩ ⟨hV, hy⟩
      exact rightPart_subset hV hy
    · refine IsOpen.prod ?_ (isOpen_rightPart ξ _)
      exact (SorgenfreyLine.isOpen_Ici (toReal.symm (-e ξ))).preimage ((continuous_apply n).comp
        (continuous_fst.comp (continuous_snd.comp hc)))
    · exact (lv_eq hl).ge
  · refine ⟨{V | e ξ ≤ rv he hi V.val n} ×ˢ leftPart ξ (den n), ?_, ?_, ?_, hx⟩
    · rintro ⟨V, y⟩ ⟨hV, hy⟩
      exact leftPart_subset hV hy
    · refine IsOpen.prod ?_ (isOpen_leftPart ξ _)
      exact (SorgenfreyLine.isOpen_Ici (toReal.symm (e ξ))).preimage ((continuous_apply n).comp
        (continuous_snd.comp (continuous_snd.comp hc)))
    · exact (rv_eq hr).ge

/-! ### Neighbourhoods -/

theorem exists_bound_pi {T : Set (ℕ → ℝₗ)} (hT : IsOpen T) {a : ℕ → ℝ}
    (ha : (fun n ↦ toReal.symm (a n)) ∈ T) :
    ∃ N k : ℕ, ∀ b : ℕ → ℝ, (∀ n < N, a n ≤ b n ∧ b n < a n + 1 / ((k : ℝ) + 1)) →
      (fun n ↦ toReal.symm (b n)) ∈ T := by
  classical
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hT _ ha
  have hk (n : I) : ∃ k : ℕ, ∀ y : ℝ, a n ≤ y → y < a n + 1 / ((k : ℝ) + 1) →
      toReal.symm y ∈ u n := by
    obtain ⟨y, hy, hyu⟩ := (SorgenfreyLine.nhds_basis_Ico (toReal.symm (a n))).mem_iff.1
      ((hu n n.property).1.mem_nhds (hu n n.property).2)
    have hy' : a n < toReal y := hy
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.2 hy')
    refine ⟨k, fun z h₁ h₂ ↦ hyu ⟨h₁, ?_⟩⟩
    change z < toReal y
    linarith
  choose k hk using hk
  refine ⟨I.sup id + 1, Finset.univ.sup k, fun b hb ↦ hIu fun n hn ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := hb n (Nat.lt_succ_of_le (Finset.le_sup (f := id) hn))
  refine hk ⟨n, hn⟩ _ h₁ (h₂.trans_le ?_)
  have hle : (k ⟨n, hn⟩ : ℝ) ≤ (Finset.univ.sup k : ℕ) := by
    exact_mod_cast Finset.le_sup (f := k) (Finset.mem_univ (⟨n, hn⟩ : I))
  gcongr

theorem exists_bound_bits {S : Set (ℕ × ℕ → Bool)} (hS : IsOpen S) {a : ℕ × ℕ → Bool}
    (ha : a ∈ S) : ∃ N : ℕ, ∀ b : ℕ × ℕ → Bool, (∀ i < N, ∀ j < N, b (i, j) = a (i, j)) →
      b ∈ S := by
  classical
  obtain ⟨I, u, hu, hIu⟩ := isOpen_pi_iff.1 hS _ ha
  refine ⟨I.sup (fun p ↦ max p.1 p.2) + 1, fun b hb ↦ hIu fun p hp ↦ ?_⟩
  have hle : max p.1 p.2 ≤ I.sup fun p ↦ max p.1 p.2 :=
    Finset.le_sup (f := fun p : ℕ × ℕ ↦ max p.1 p.2) hp
  rw [show b p = a p from hb p.1 (Nat.lt_succ_of_le ((le_max_left _ _).trans hle)) p.2
    (Nat.lt_succ_of_le ((le_max_right _ _).trans hle))]
  exact (hu p hp).2

/-- A neighbourhood of an open set contains all open sets with the same first bits whose first
ends have moved a little in the permitted directions. -/
theorem exists_bound_code {W : Set (Par he hi)} (hW : IsOpen W) {U : Par he hi} (hU : U ∈ W) :
    ∃ N k : ℕ, ∀ V : Par he hi, (∀ i < N, ∀ j < N, bit V.val (i, j) = bit U.val (i, j)) →
      (∀ n < N, lv he hi U.val n ≤ lv he hi V.val n ∧
        lv he hi V.val n < lv he hi U.val n + 1 / ((k : ℝ) + 1)) →
      (∀ n < N, rv he hi U.val n ≤ rv he hi V.val n ∧
        rv he hi V.val n < rv he hi U.val n + 1 / ((k : ℝ) + 1)) → V ∈ W := by
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
  obtain ⟨S, T, hS, hT, hSU, hTU, hST⟩ := isOpen_prod_iff.1 hO _ _ hU
  obtain ⟨T₁, T₂, hT₁, hT₂, h₁U, h₂U, hTT⟩ := isOpen_prod_iff.1 hT _ _ hTU
  obtain ⟨N₀, h₀⟩ := exists_bound_bits hS hSU
  obtain ⟨N₁, k₁, h₁⟩ := exists_bound_pi hT₁ h₁U
  obtain ⟨N₂, k₂, h₂⟩ := exists_bound_pi hT₂ h₂U
  refine ⟨max N₀ (max N₁ N₂), max k₁ k₂, fun V hb hl hr ↦ hST ⟨?_, hTT ⟨?_, ?_⟩⟩⟩
  · exact h₀ _ fun i hi' j hj ↦ hb i (lt_max_of_lt_left hi') j (lt_max_of_lt_left hj)
  · refine h₁ _ fun n hn ↦ ?_
    have := hl n (lt_max_of_lt_right (lt_max_of_lt_left hn))
    exact ⟨this.1, this.2.trans_le (by gcongr; exact le_max_left _ _)⟩
  · refine h₂ _ fun n hn ↦ ?_
    have := hr n (lt_max_of_lt_right (lt_max_of_lt_right hn))
    exact ⟨this.1, this.2.trans_le (by gcongr; exact le_max_right _ _)⟩

/-! ### The parameter space is hereditarily Lindelöf -/

theorem exists_uncountable_fiber {C : Type} [Countable C] (f : OmegaOne → C) :
    ∃ c, ¬{α | f α = c}.Countable := by
  by_contra! h
  have : (⋃ c, {α | f α = c}) = Set.univ := by
    ext α
    simp
  exact not_countable (countable_univ_iff.1 (this ▸ countable_iUnion h))

theorem lt_of_floor_eq {a b δ : ℝ} (hδ : 0 < δ) (h : ⌊b / δ⌋ = ⌊a / δ⌋) : b < a + δ := by
  have h₁ := Int.lt_floor_add_one (b / δ)
  have h₂ := Int.floor_le (a / δ)
  rw [h] at h₁
  have h₃ : b / δ < a / δ + 1 := by linarith
  have h₄ : a / δ + 1 = (a + δ) / δ := by field_simp
  rwa [h₄, div_lt_div_iff_of_pos_right hδ] at h₃

/-- If the split points are entangled, the space of open sets is hereditarily Lindelöf. -/
theorem hereditarilyLindelof
    (hent : ∀ (J : Type) [Finite J] (t : J → Prop) (A : Set OmegaOne)
      (g : OmegaOne → J → OmegaOne), ¬A.Countable → (∀ α ∈ A, Function.Injective (g α)) →
        ∃ α ∈ A, ∃ β ∈ A, α < β ∧ ∀ i, (t i → e (g β i) ≤ e (g α i)) ∧
          (¬t i → e (g α i) ≤ e (g β i))) :
    HereditarilyLindelofSpace (Par he hi) := by
  classical
  refine Solutions.MooreLSpace.hereditarilyLindelofSpace_of_forall_not_rightSeparated
    isTopologicalBasis_opens fun U W hW hU ↦ ?_
  choose N k hNk using fun α ↦ exists_bound_code (hW α) (hU α)
  let L (α : OmegaOne) (n : ℕ) : Prop := ∃ ξ, LeftEnd he hi (U α).val ξ n
  let R (α : OmegaOne) (n : ℕ) : Prop := ∃ ξ, RightEnd he hi (U α).val ξ n
  let δ (α : OmegaOne) : ℝ := 1 / ((k α : ℝ) + 1)
  let f (α : OmegaOne) : (ℕ × ℕ) × Finset (ℕ × ℕ) × (Finset ℕ × Finset ℕ) ×
      Finset (ℕ × ℤ) × Finset (ℕ × ℤ) :=
    ((N α, k α), ((Finset.range (N α) ×ˢ Finset.range (N α)).filter
        fun p ↦ bit (U α).val p = true),
      ((Finset.range (N α)).filter (L α), (Finset.range (N α)).filter (R α)),
      (Finset.range (N α)).image fun n ↦ (n, ⌊lv he hi (U α).val n / δ α⌋),
      (Finset.range (N α)).image fun n ↦ (n, ⌊rv he hi (U α).val n / δ α⌋))
  obtain ⟨c, hc⟩ := exists_uncountable_fiber f
  obtain ⟨α₀, hα₀⟩ : {α | f α = c}.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hc (h ▸ countable_empty)
  let A := {α | f α = c}
  have hN {α : OmegaOne} (h : α ∈ A) : N α = N α₀ :=
    congrArg (fun c ↦ c.1.1) ((show f α = c from h).trans hα₀.symm)
  have hK {α : OmegaOne} (h : α ∈ A) : δ α = δ α₀ := by
    have : k α = k α₀ := congrArg (fun c ↦ c.1.2) ((show f α = c from h).trans hα₀.symm)
    simp only [δ, this]
  have hB {α : OmegaOne} (h : α ∈ A) {i j : ℕ} (hi' : i < N α₀) (hj : j < N α₀) :
      bit (U α).val (i, j) = bit (U α₀).val (i, j) := by
    have := congrArg (fun c ↦ (i, j) ∈ c.2.1) ((show f α = c from h).trans hα₀.symm)
    simp only [f, Finset.mem_filter, Finset.mem_product, Finset.mem_range, hN h, hi', hj,
      true_and, eq_iff_iff] at this
    exact Bool.eq_iff_iff.2 this
  have hL {α : OmegaOne} (h : α ∈ A) {n : ℕ} (hn : n < N α₀) : L α n ↔ L α₀ n := by
    have := congrArg (fun c ↦ n ∈ c.2.2.1.1) ((show f α = c from h).trans hα₀.symm)
    simpa only [f, Finset.mem_filter, Finset.mem_range, hN h, hn, true_and, eq_iff_iff] using this
  have hR {α : OmegaOne} (h : α ∈ A) {n : ℕ} (hn : n < N α₀) : R α n ↔ R α₀ n := by
    have := congrArg (fun c ↦ n ∈ c.2.2.1.2) ((show f α = c from h).trans hα₀.symm)
    simpa only [f, Finset.mem_filter, Finset.mem_range, hN h, hn, true_and, eq_iff_iff] using this
  have hfl {α : OmegaOne} (h : α ∈ A) {n : ℕ} (hn : n < N α₀) :
      ⌊lv he hi (U α).val n / δ α₀⌋ = ⌊lv he hi (U α₀).val n / δ α₀⌋ := by
    have := congrArg (fun c ↦ c.2.2.2.1) ((show f α = c from h).trans hα₀.symm)
    simp only [f] at this
    have hm := this ▸ Finset.mem_image_of_mem
      (fun n ↦ (n, ⌊lv he hi (U α).val n / δ α⌋)) (Finset.mem_range.2 ((hN h).symm ▸ hn))
    obtain ⟨m, _, hm⟩ := Finset.mem_image.1 hm
    obtain ⟨rfl, hm⟩ := Prod.mk.inj hm
    rw [← hK h, ← hm, hK h]
  have hfr {α : OmegaOne} (h : α ∈ A) {n : ℕ} (hn : n < N α₀) :
      ⌊rv he hi (U α).val n / δ α₀⌋ = ⌊rv he hi (U α₀).val n / δ α₀⌋ := by
    have := congrArg (fun c ↦ c.2.2.2.2) ((show f α = c from h).trans hα₀.symm)
    simp only [f] at this
    have hm := this ▸ Finset.mem_image_of_mem
      (fun n ↦ (n, ⌊rv he hi (U α).val n / δ α⌋)) (Finset.mem_range.2 ((hN h).symm ▸ hn))
    obtain ⟨m, _, hm⟩ := Finset.mem_image.1 hm
    obtain ⟨rfl, hm⟩ := Prod.mk.inj hm
    rw [← hK h, ← hm, hK h]
  let J := {n : Fin (N α₀) // L α₀ n} ⊕ {n : Fin (N α₀) // R α₀ n}
  let g (α : OmegaOne) : J → OmegaOne := Sum.elim
    (fun n ↦ if h : L α n.val then h.choose else ⊥) (fun n ↦ if h : R α n.val then h.choose else ⊥)
  have hgl {α : OmegaOne} (h : α ∈ A) (n : {n : Fin (N α₀) // L α₀ n}) :
      LeftEnd he hi (U α).val (g α (Sum.inl n)) n.val := by
    have hex : L α n.val := (hL h n.val.isLt).2 n.property
    simp only [g, Sum.elim_inl, dite_eq_left hex]
    exact hex.choose_spec
  have hgr {α : OmegaOne} (h : α ∈ A) (n : {n : Fin (N α₀) // R α₀ n}) :
      RightEnd he hi (U α).val (g α (Sum.inr n)) n.val := by
    have hex : R α n.val := (hR h n.val.isLt).2 n.property
    simp only [g, Sum.elim_inr, dite_eq_left hex]
    exact hex.choose_spec
  have hinj (α : OmegaOne) (h : α ∈ A) : Function.Injective (g α) := by
    rintro (n | n) (m | m) hnm
    · have := hgl h n
      rw [hnm] at this
      exact congrArg Sum.inl (Subtype.ext (Fin.ext (this.index_unique (hgl h m))))
    · have := hgl h n
      rw [hnm] at this
      exact (this.not_rightEnd (hgr h m)).elim
    · have := hgl h m
      rw [← hnm] at this
      exact (this.not_rightEnd (hgr h n)).elim
    · have := hgr h n
      rw [hnm] at this
      exact congrArg Sum.inr (Subtype.ext (Fin.ext (this.index_unique (hgr h m))))
  obtain ⟨α, hα, β, hβ, hαβ, hgt⟩ := hent J (fun i ↦ i.isLeft = true) A g hc hinj
  have hδ : 0 < δ α₀ := by positivity
  refine ⟨α, β, hαβ, hNk α (U β) (fun i hi' j hj ↦ ?_) (fun n hn ↦ ⟨?_, ?_⟩) fun n hn ↦ ⟨?_, ?_⟩⟩
  · rw [hN hα] at hi' hj
    rw [hB hα hi' hj, hB hβ hi' hj]
  · rw [hN hα] at hn
    by_cases hn' : L α₀ n
    · have h₁ := hgl hα ⟨⟨n, hn⟩, hn'⟩
      have h₂ := hgl hβ ⟨⟨n, hn⟩, hn'⟩
      rw [lv_eq h₁, lv_eq h₂]
      exact neg_le_neg ((hgt (Sum.inl ⟨⟨n, hn⟩, hn'⟩)).1 rfl)
    · rw [lv_of_not (fun h ↦ hn' ((hL hα hn).1 h)), lv_of_not (fun h ↦ hn' ((hL hβ hn).1 h))]
  · rw [hN hα] at hn
    change _ < _ + δ α
    rw [hK hα]
    exact lt_of_floor_eq hδ ((hfl hβ hn).trans (hfl hα hn).symm)
  · rw [hN hα] at hn
    by_cases hn' : R α₀ n
    · have h₁ := hgr hα ⟨⟨n, hn⟩, hn'⟩
      have h₂ := hgr hβ ⟨⟨n, hn⟩, hn'⟩
      rw [rv_eq h₁, rv_eq h₂]
      exact (hgt (Sum.inr ⟨⟨n, hn⟩, hn'⟩)).2 (by simp)
    · rw [rv_of_not (fun h ↦ hn' ((hR hα hn).1 h)), rv_of_not (fun h ↦ hn' ((hR hβ hn).1 h))]
  · rw [hN hα] at hn
    change _ < _ + δ α
    rw [hK hα]
    exact lt_of_floor_eq hδ ((hfr hβ hn).trans (hfr hα hn).symm)

end TopologyByExample.OpenProblems.Resolved.SplitUniversal
