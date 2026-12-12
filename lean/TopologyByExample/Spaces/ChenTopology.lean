/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenSelection
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# The topology of the selected points

An open neighbourhood imposes a strict lower bound on height and restricts
a finite number of sets of omitted letters. A directed set with a positive
point has a cofinal part in a single stage, as in Proposition 6.2 of Yuxu
Chen's *A non-sober core-compact meet-continuous dcpo*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample

open Chen

/-- The zero layer together with the selected positive points. -/
@[ext] structure ChenDcpo where
  /-- The point in the ambient height and mask order. -/
  val : Point
  /-- A positive point must have been selected by the recursion. -/
  mem : val.h = 0 ∨ ∃ a n, val = selection.choose a n

namespace ChenDcpo

/-- The natural order inherited from the height and mask order. -/
instance : PartialOrder ChenDcpo := PartialOrder.lift val (fun _ _ h ↦ ChenDcpo.ext h)

/-- The point at a selected position. -/
def pt (a : Stage) (n : ℕ) : ChenDcpo := ⟨selection.choose a n, Or.inr ⟨a,n,rfl⟩⟩

/-- Every mask occurs at height zero. -/
def ground (A : Mask) : ChenDcpo := ⟨floorPt A, Or.inl rfl⟩

instance : Nonempty ChenDcpo := ⟨ground fun _ ↦ ∅⟩

/-- The basic neighbourhoods used to define the topology. -/
def cyl (t : ℝ) (A : Mask) (n : ℕ) :=
  {x : ChenDcpo | t < x.val.h ∧ ∀ j < n, x.val.A j ⊆ A j}

instance : TopologicalSpace ChenDcpo where
  IsOpen U := ∀ x ∈ U, ∃ t < x.val.h, ∃ n, cyl t x.val.A n ⊆ U
  isOpen_univ x _ := ⟨-1, by linarith [x.val.low], 0, subset_univ _⟩
  isOpen_inter _ _ h1 h2 x hx := by
    obtain ⟨u, hu, n, hn⟩ := h1 x hx.1
    obtain ⟨v, hv, m, hm⟩ := h2 x hx.2
    refine ⟨max u v, max_lt hu hv, max n m, fun y hy ↦ ⟨hn ?_, hm ?_⟩⟩
    · exact ⟨lt_of_le_of_lt (le_max_left _ _) hy.1,
        fun j hj ↦ hy.2 j (hj.trans_le (le_max_left _ _))⟩
    · exact ⟨lt_of_le_of_lt (le_max_right _ _) hy.1,
        fun j hj ↦ hy.2 j (hj.trans_le (le_max_right _ _))⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hx⟩ := hx
    obtain ⟨t, ht, n, hn⟩ := h s hs x hx
    exact ⟨t, ht, n, hn.trans (subset_sUnion_of_mem hs)⟩

/-- Cylinders are open. -/
theorem open_cyl (t : ℝ) (A : Mask) (n : ℕ) : IsOpen (cyl t A n) :=
  fun _ hx ↦ ⟨t, hx.1, n, fun _ hy ↦
    ⟨hy.1, fun j hj ↦ (hy.2 j hj).trans (hx.2 j hj)⟩⟩

/-- Specialisation gives exactly the order used in the construction. -/
theorem spec_iff {x y : ChenDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    have hc (t) (ht : t < x.val.h) (n) :=
      h _ (open_cyl t x.val.A n) ⟨ht, fun _ _ ↦ Finset.Subset.refl _⟩
    refine ⟨le_of_not_gt fun ht ↦ (lt_irrefl _ (hc _ ht 0).1), fun j ↦ ?_⟩
    exact (hc (-1) (by linarith [x.val.low]) (j+1)).2 j (Nat.lt_succ_self _)
  · intro h U ho hx
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    exact hn ⟨ht.trans_le h.1, fun j _ ↦ h.2 j⟩

instance : T0Space ChenDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

instance : SecondCountableTopology ChenDcpo := by
  let B := fun d : ℚ × Word ↦ {x : ChenDcpo | (d.1 : ℝ) < x.val.h ∧
    ∀ i : Fin d.2.1, x.val.A i.val ⊆ d.2.2 i}
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨d, rfl⟩ x hx
    exact ⟨_, hx.1, d.2.1, fun _ hy ↦
      ⟨hy.1, fun i ↦ (hy.2 i.val i.isLt).trans (hx.2 i)⟩⟩
  · intro x U hx ho
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn ht
    exact ⟨_, mem_range_self (f := B) (r, initWord x.val.A n),
      ⟨hr', fun _ ↦ Finset.Subset.refl _⟩,
      fun _ hy ↦ hn ⟨hr.trans hy.1, fun j hj ↦ hy.2 ⟨j,hj⟩⟩⟩

/-- A point in the closure dominating a set is already its specialisation supremum. -/
theorem lub_of_closure {D : Set ChenDcpo} {x : ChenDcpo} (hx : x ∈ closure D)
    (h : ∀ y ∈ D, y ≤ x) : IsSpecLUB D x := by
  refine ⟨fun y hy ↦ spec_iff.mpr (h y hy), fun z hz ↦ ?_⟩
  exact closure_minimal (show D ⊆ closure {z} from fun y hy ↦ hz y hy) isClosed_closure hx


/-- The order approximation at a stage implies topological convergence. -/
theorem tendsto_pt {a : Stage} {x : ChenDcpo}
    (ha : Approaches (selection.choose a) x.val) : Tendsto (pt a) atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U ho hx
  obtain ⟨t, ht, n, hn⟩ := ho x hx
  have he : ∀ᶠ m in atTop, ∀ j ∈ Finset.range n, (selection.choose a m).A j = x.val.A j :=
    (eventually_all_finset _).mpr fun j _ ↦ ha.coord j
  filter_upwards [he, ha.height t ht] with m hm htm
  exact hn ⟨htm, fun j hj ↦ (hm j (Finset.mem_range.mpr hj)).subset⟩

private theorem stage_limit (a : Stage) (S : Set ℕ) (hs : S.Nonempty) :
    ∃ x ∈ closure (pt a '' S), ∀ n ∈ S, pt a n ≤ x := by
  obtain ⟨i, hi⟩ := hs
  rcases selection.choose_spec.shape a with h|⟨b, m, h⟩
  · refine ⟨pt a i, subset_closure (mem_image_of_mem _ hi), fun n _ ↦ ?_⟩
    change selection.choose a n ≤ selection.choose a i
    rw [h n, h i]
  by_cases hb : BddAbove S
  · exact ⟨pt a (sSup S), subset_closure (mem_image_of_mem _ (Nat.sSup_mem ⟨i, hi⟩ hb)),
      fun n hn ↦ h.mono (le_csSup hb hn)⟩
  refine ⟨pt b m, mem_closure_iff.mpr ?_, fun n _ ↦ h.le n⟩
  intro U ho hu
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((tendsto_pt (a := a) (x := pt b m) h).eventually (ho.eventually_mem hu))
  obtain ⟨n, hn, hkn⟩ := not_bddAbove_iff.mp hb k
  exact ⟨pt a n, hk n hkn.le, mem_image_of_mem _ hn⟩

private theorem positive_limit (D : Set ChenDcpo) (hd : DirectedOn SpecLE D)
    (hp : ∃ x ∈ D, 0 < x.val.h) : ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
  let A := {a | ∃ n, pt a n ∈ D ∧ 0 < (pt a n).val.h}
  have ha : A.Nonempty := by
    obtain ⟨x, hx, hpos⟩ := hp
    obtain ⟨a,n,he⟩ := x.mem.resolve_left hpos.ne'
    obtain rfl := ChenDcpo.ext (x := x) (y := pt a n) he
    exact ⟨a, n, hx, hpos⟩
  obtain ⟨a, ⟨i, hi, hip⟩, hmin⟩ := wellFounded_lt.has_min A ha
  let S := {n | pt a n ∈ D}
  obtain ⟨x, hx, hle⟩ := stage_limit a S ⟨i, hi⟩
  refine ⟨x, closure_mono (image_subset_iff.mpr subset_rfl) hx, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, haz, hyz⟩ := hd _ hi _ hy
  have hpos := hip.trans_le (spec_iff.mp haz).1
  obtain ⟨b,m,he⟩ := z.mem.resolve_left hpos.ne'
  obtain rfl := ChenDcpo.ext (x := z) (y := pt b m) he
  have hba : b ≤ a := selection.choose_spec.rank a b i m hip (spec_iff.mp haz)
  have hbe := hba.antisymm (le_of_not_gt (hmin b ⟨m, hz, hpos⟩))
  subst b
  exact (spec_iff.mp hyz).trans (hle m hz)

private theorem ground_limit (D : Set ChenDcpo) (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) (hz : ∀ x ∈ D, x.val.h = 0) :
    ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
  classical
  obtain ⟨d, hd'⟩ := hn
  have minimize (j : ℕ) : ∃ z ∈ D, ∀ y ∈ D, z.val.A j ⊆ y.val.A j := by
    have he : ∃ n : ℕ, ∃ z ∈ D, (z.val.A j).card = n := ⟨_,d,hd',rfl⟩
    obtain ⟨z, hz, hcard⟩ := Nat.find_spec he
    refine ⟨z, hz, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hzw, hyw⟩ := hd z hz y hy
    have hle : (z.val.A j).card ≤ (w.val.A j).card :=
      hcard.le.trans (Nat.find_min' he ⟨w, hw, rfl⟩)
    rw [← Finset.eq_of_subset_of_card_le ((spec_iff.mp hzw).2 j) hle]
    exact (spec_iff.mp hyw).2 j
  choose z hm hsub using minimize
  let A : Mask := fun j ↦ (z j).val.A j
  refine ⟨ground A, mem_closure_iff.mpr ?_, fun y hy ↦
    ⟨(hz y hy).le, fun j ↦ hsub j y hy⟩⟩
  intro U ho hu
  obtain ⟨t, ht, n, hn⟩ := ho _ hu
  suffices ∃ y ∈ D, ∀ j < n, y.val.A j ⊆ A j by
    obtain ⟨y, hy, h⟩ := this
    exact ⟨y, hn ⟨lt_of_lt_of_le ht y.val.low, h⟩, hy⟩
  clear hn
  induction n with
  | zero => exact ⟨d, hd', fun _ hj ↦ (Nat.not_lt_zero _ hj).elim⟩
  | succ n ih =>
    obtain ⟨y, hy, h⟩ := ih
    obtain ⟨w, hw, hyw, hzw⟩ := hd y hy _ (hm n)
    refine ⟨w, hw, fun j hj ↦ ?_⟩
    rcases (Nat.lt_succ_iff.mp hj).eq_or_lt with rfl|hl
    · exact (spec_iff.mp hzw).2 _
    · exact ((spec_iff.mp hyw).2 j).trans (h j hl)

instance : DSpace ChenDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    have h : ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
      by_cases hp : ∃ x ∈ D, 0 < x.val.h
      · exact positive_limit D hd hp
      · push Not at hp
        exact ground_limit D hn hd fun x hx ↦ (hp x hx).antisymm x.val.low
    obtain ⟨x, hx, hle⟩ := h
    exact ⟨x, lub_of_closure hx hle, hx⟩

end ChenDcpo

end TopologyByExample
