/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.SparseTwin023
import Mathlib.Tactic

/-!
# The real line refined by rank tails

Give each positive countable ordinal a set of real numbers meeting
every uncountable closed set. Add the open upper tails of this rank
function to the topology. Above some countable rank each new open set
agrees with an ordinary open superset.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.MobiRanks

open BernsteinRecursion BernsteinUncountableClosed

/-- A partition of the line meeting every uncountable closed set in each positive rank. -/
theorem partition :
    ∃ r : ℝ → OmegaOne, (∀ x, ⊥ < r x) ∧ ∀ C : UClosed, ∀ α : OmegaOne, ⊥ < α →
      ∃ x ∈ C.val, r x = α := by
  classical
  have hw : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega (1 : Ordinal.{0})).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ : Nonempty (Index ≃ UClosed × OmegaOne) := Cardinal.eq.mp (by
    rw [cardinal_index, mk_prod, cardinal_family, hw, lift_id, lift_id, mul_eq_left
      aleph0_le_continuum aleph_one_le_continuum (aleph0_pos.trans aleph0_lt_aleph_one).ne'])
  let F (i : Index) := (e i).1.val
  have hf (i : Index) : #(F i) = 𝔠 := cardinal_member _
  let p (i : Index) := (BernsteinRecursion.pairs F hf i).1
  have hi : Injective p := first_injective F hf
  obtain ⟨d, hd⟩ := exists_gt (⊥ : OmegaOne)
  let r (x : ℝ) := (e (invFun p x)).2
  refine ⟨fun x ↦ if ⊥ < r x then r x else d, fun x ↦ ?_, fun C α hα ↦ ?_⟩
  · by_cases h : ⊥ < r x <;> simp [h, hd]
  let i := e.symm (C, α)
  have he : e i = (C, α) := e.apply_symm_apply _
  refine ⟨p i, ?_, ?_⟩
  · rw [show C.val = F i by simp [F, he]]
    exact (pairs_spec F hf i).1
  simp [r, leftInverse_invFun hi i, he, hα]

/-- The points of the refined line. -/
structure Line where
  /-- Underlying real coordinate. -/
  val : ℝ

/-- The positive rank assigned by the partition. -/
def level (t : Line) : OmegaOne := partition.choose t.val

theorem positive (t : Line) : ⊥ < level t := partition.choose_spec.1 _

/-- Every rank meets each dense Gδ in every ordinary open interval. -/
theorem realize {I G : Set ℝ} (ho : IsOpen I) (hn : I.Nonempty)
    (hg : IsGδ G) (hd : Dense G) {α : OmegaOne} (ha : ⊥ < α) :
    ∃ t : Line, t.val ∈ I ∧ t.val ∈ G ∧ level t = α := by
  let S := I ∩ G
  have hs : ¬ S.Countable := by
    intro hc
    have := hc.to_subtype
    have d := dense_iInter_of_isOpen (f := fun x : S ↦ ({x.val} : Set ℝ)ᶜ)
      (fun _ ↦ isOpen_compl_singleton) (fun _ ↦ dense_compl_singleton _)
    have h := Dense.inter_of_Gδ hg (IsGδ.iInter fun _ ↦ isOpen_compl_singleton.isGδ) hd d
    obtain ⟨x, ⟨hxg, hxs⟩, hx⟩ := h.exists_mem_open ho hn
    exact mem_iInter.mp hxs (⟨x, hx, hxg⟩ : S) rfl
  have hS : PolishSpace S := (ho.isGδ.inter hg).polishSpace
  have : Uncountable S := not_countable_iff.mp fun h ↦ hs (countable_coe_iff.mp h)
  obtain ⟨f, _, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := S) not_countable_univ
  let g : (ℕ → Bool) → ℝ := Subtype.val ∘ f
  have hc : IsClosed (range g) := (isCompact_range (continuous_subtypeVal.comp hf)).isClosed
  have hu : ¬ (range g).Countable := by
    intro h
    have hj : Injective g := Subtype.val_injective.comp hi
    have hh := h.le_aleph0
    rw [mk_range_eq g hj, ← power_def, mk_bool, mk_nat, two_power_aleph0] at hh
    exact aleph0_lt_continuum.not_ge hh
  obtain ⟨x, hx, he⟩ := partition.choose_spec.2 ⟨range g, hc, hu⟩ α ha
  have hm : x ∈ S := by
    obtain ⟨t, rfl⟩ := hx
    exact (f t).property
  exact ⟨⟨x⟩, hm.1, hm.2, he⟩

/-- The tail of ranks strictly greater than α. -/
def tail (α : OmegaOne) : Set Line := {t | α < level t}

/-- An ordinary open set restricted to a rank tail. -/
def patch (I : Set ℝ) (α : OmegaOne) : Set Line := {t | t.val ∈ I ∧ α < level t}

instance : TopologicalSpace Line where
  IsOpen U := ∀ t ∈ U, ∃ I : Set ℝ, ∃ α, IsOpen I ∧ t ∈ patch I α ∧ patch I α ⊆ U
  isOpen_univ t _ := ⟨univ, ⊥, isOpen_univ, ⟨mem_univ _, positive t⟩, subset_univ _⟩
  isOpen_inter _ _ hu hv t ht := by
    obtain ⟨I, α, hi, h, hs⟩ := hu t ht.1
    obtain ⟨J, β, hj, k, hk⟩ := hv t ht.2
    exact ⟨I ∩ J, max α β, hi.inter hj, ⟨⟨h.1, k.1⟩, max_lt h.2 k.2⟩, fun x hx ↦
      ⟨hs ⟨hx.1.1, (max_lt_iff.mp hx.2).1⟩, hk ⟨hx.1.2, (max_lt_iff.mp hx.2).2⟩⟩⟩
  isOpen_sUnion _ hu t ht := by
    obtain ⟨U, hU, h⟩ := mem_sUnion.mp ht
    obtain ⟨I, α, hi, hx, hs⟩ := hu _ hU t h
    exact ⟨I, α, hi, hx, hs.trans (subset_sUnion_of_mem hU)⟩

theorem open_patch {I : Set ℝ} (ho : IsOpen I) (α : OmegaOne) : IsOpen (patch I α) :=
  fun _ h ↦ ⟨I, α, ho, h, Subset.rfl⟩

theorem open_tail (α : OmegaOne) : IsOpen (tail α) :=
  fun _ h ↦ ⟨univ, α, isOpen_univ, ⟨mem_univ _, h⟩, fun _ h ↦ h.2⟩

theorem patch_ne {I : Set ℝ} (ho : IsOpen I) (hn : I.Nonempty) (α : OmegaOne) :
    (patch I α).Nonempty := by
  obtain ⟨β, hb⟩ := exists_gt α
  obtain ⟨x, hx, _, he⟩ := realize ho hn isOpen_univ.isGδ dense_univ (bot_le.trans_lt hb)
  exact ⟨x, hx, hb.trans_eq he.symm⟩

instance : T2Space Line := by
  refine (t2Space_iff _).mpr fun x y h ↦ ?_
  have hn : x.val ≠ y.val := fun he ↦ h (by cases x; cases y; simp_all)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hn
  exact ⟨_, _, open_patch hu ⊥, open_patch hv ⊥, ⟨hx, positive _⟩, ⟨hy, positive _⟩,
    disjoint_left.mpr fun _ h₁ h₂ ↦ disjoint_left.mp hd h₁.1 h₂.1⟩

/-- Fixed countable basis on the ordinary line. -/
def intervals := (exists_seq_basis ℝ).choose

theorem basis : IsTopologicalBasis (range intervals) := (exists_seq_basis ℝ).choose_spec

theorem interval_open (n : ℕ) : IsOpen (intervals n) := basis.isOpen (mem_range_self n)

theorem refine_patch {U : Set Line} (ho : IsOpen U) {t : Line} (ht : t ∈ U) :
    ∃ n α, t ∈ patch (intervals n) α ∧ patch (intervals n) α ⊆ U := by
  obtain ⟨I, α, hi, h, hs⟩ := ho t ht
  obtain ⟨_, ⟨n, rfl⟩, hm, hn⟩ := basis.exists_subset_of_mem_open h.1 hi
  exact ⟨n, α, ⟨hm, h.2⟩, fun _ hx ↦ hs ⟨hn hx.1, hx.2⟩⟩

theorem point_countable : HasPointCountableBase Line := by
  let f (p : ℕ × OmegaOne) := patch (intervals p.1) p.2
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact open_patch (interval_open _) _
  · intro t U ht ho
    obtain ⟨n, α, h, hs⟩ := refine_patch ho ht
    exact ⟨_, mem_range_self (n, α), h, hs⟩
  intro t
  refine (((countable_univ (α := ℕ)).prod (OmegaOne.countable_Iio (level t))).image f).mono ?_
  rintro _ ⟨⟨p, rfl⟩, hp⟩
  exact ⟨p, ⟨mem_univ _, hp.2⟩, rfl⟩

/-- Indices of ordinary basic opens eventually contained in a set. -/
def index (U : Set Line) := {n : ℕ | ∃ α, patch (intervals n) α ⊆ U}

/-- Ordinary open hull. -/
def hull (U : Set Line) := ⋃ n : index U, intervals n.val

theorem open_hull (U : Set Line) : IsOpen (hull U) :=
  isOpen_iUnion fun _ ↦ interval_open _

theorem hull_mem {U : Set Line} (ho : IsOpen U) {t : Line} (ht : t ∈ U) : t.val ∈ hull U := by
  obtain ⟨n, α, hm, hs⟩ := refine_patch ho ht
  exact mem_iUnion.mpr ⟨⟨n, α, hs⟩, hm.1⟩

theorem eventual (U : Set Line) :
    ∃ β, ∀ t : Line, β < level t → t.val ∈ hull U → t ∈ U := by
  choose f hf using fun n : index U ↦ n.property
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  refine ⟨β, fun t ht hm ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hm
  exact hf n ⟨hn, (hb (mem_range_self n)).trans_lt ht⟩

/-- Above this threshold the open hull contains no extra points. -/
def cutoff (U : Set Line) : OmegaOne := (eventual U).choose

theorem of_hull {U : Set Line} {t : Line} (ht : cutoff U < level t) (hm : t.val ∈ hull U) :
    t ∈ U := (eventual U).choose_spec t ht hm


theorem dense_hull {U : Set Line} (ho : IsOpen U) (hd : Dense U) : Dense (hull U) := by
  refine dense_iff_inter_open.mpr fun I hi hn ↦ ?_
  obtain ⟨x, hx, hy⟩ := hd.exists_mem_open (open_patch hi ⊥) (patch_ne hi hn ⊥)
  exact ⟨x.val, hy.1, hull_mem ho hx⟩

instance : BaireSpace Line := by
  refine ⟨fun U ho hd ↦ dense_iff_inter_open.mpr fun W hw hn ↦ ?_⟩
  obtain ⟨t, ht⟩ := hn
  obtain ⟨I, α, hi, hm, hs⟩ := hw t ht
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable ((countable_range (cutoff ∘ U)).insert α)
  obtain ⟨γ, hc⟩ := exists_gt β
  obtain ⟨x, hx, h, he⟩ := realize hi ⟨_, hm.1⟩ (IsGδ.iInter fun n ↦ (open_hull (U n)).isGδ)
    (dense_iInter_of_isOpen (fun n ↦ open_hull (U n)) (fun n ↦ dense_hull (ho n) (hd n)))
    (bot_le.trans_lt hc)
  have hx' : β < level x := hc.trans_eq he.symm
  exact ⟨x, hs ⟨hx, (hb (mem_insert _ _)).trans_lt hx'⟩, mem_iInter.mpr fun n ↦
    of_hull ((hb (.inr (mem_range_self n))).trans_lt hx') (mem_iInter.mp h n)⟩

theorem hull_subset_closure {U V : Set Line} (hv : IsOpen V)
    (hd : U ⊆ closure V) : hull U ⊆ closure (hull V) := by
  intro x hx
  refine mem_closure_iff.mpr fun I hi hm ↦ ?_
  obtain ⟨t, ht⟩ := patch_ne (hi.inter (open_hull U)) ⟨x, hm, hx⟩ (cutoff U)
  obtain ⟨u, hu, hmu⟩ := mem_closure_iff.mp (hd (of_hull ht.2 ht.1.2)) _
    (open_patch hi (cutoff U)) ⟨ht.1.1, ht.2⟩
  exact ⟨u.val, hu.1, hull_mem hv hmu⟩

end TopologyByExample.OpenProblems.Resolved.MobiRanks
