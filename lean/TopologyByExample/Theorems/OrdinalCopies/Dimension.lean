/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Cuts
import all TopologyByExample.Theorems.PfaPseudoradial

/-!
# Identifying an image by a small family of neighbourhoods

In finite dimension too many persistent points would force a common
point in open expansions of too many disjoint closed sets. For a
countable cover by zero-dimensional subspaces, persistent points can
be eliminated one piece at a time unless one of the closed sets
already has topologically indistinguishable image points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ
open PfaPseudoradial

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X] {T : Set K} {g : K → X}

/-- One of two dimension bounds. -/
def DimensionBound (X : Type u) [TopologicalSpace X] :=
  FiniteDimensionalSpace X ∨ CountableDimensionalSpace X

private theorem disjoint_closures [R0Space X] {x y : X} (h : y ∉ closure {x}) :
    Disjoint (closure {x}) (closure {y}) := by
  refine disjoint_left.mpr fun z hx hy ↦ h (specializes_iff_mem_closure.mp ?_)
  exact (specializes_iff_mem_closure.mpr hx).trans (specializes_iff_mem_closure.mpr hy).symm

theorem no_conditions [CompactSpace K] [CountablyTightSpace X] [R0Space X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (hg : Continuous g) (C : Conditions.{u, u} g) [Nonempty C.P] : False := by
  rcases hd with hf | h
  · obtain ⟨F, hF, x, hx, hsep⟩ := C.simultaneous_limits hp hc hg
    obtain ⟨d, hdim⟩ := hf.out
    let B (i : Fin (d + 2)) := closure ({x i.val} : Set X)
    have hdis {i j : Fin (d + 2)} (hij : i < j) : Disjoint (B i) (B j) := by
      obtain ⟨U, hu, hi, hj⟩ := hsep i
      exact disjoint_closures fun h ↦ hj j hij ((specializes_iff_mem_closure.mpr h).symm.mem_open
        hu hi)
    obtain ⟨U, hu, hs, he⟩ := Escape.expand hdim B (fun _ ↦ isClosed_closure)
      (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hdis fun h ↦ (hdis h).symm)
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (f := F) (s := ⋂ i, U i) (iInter_mem.mpr
      fun i : Fin (d + 2) ↦ hx i ((hu i).mem_nhds (hs i (subset_closure rfl))))
    exact he x (mem_iInter.mp hx)
  · obtain ⟨A, ha, hz⟩ := h.out
    obtain ⟨n, p, hh⟩ := C.exists_piece ha
    have := hz n
    exact C.false_of_piece hp hc hg hh

namespace Cut

variable [CompactSpace K] [RegularSpace K] [R0Space X]

/-- All image points of this piece are topologically indistinguishable. -/
def Constant (g : K → X) (p : Cut T) : Prop :=
  ∀ a ∈ p.val, ∀ b ∈ p.val, Inseparable (g a) (g b)

omit [CompactSpace K] in
private theorem remove (hg : Continuous g) (hn : ∀ p : Cut T, ¬Constant g p)
    (p : Cut T) (x : X) : ∃ q ≤ p, ∀ b ∈ q.val, g b ∉ closure {x} := by
  have h : (p.val ∩ g ⁻¹' (closure {x})ᶜ).Nonempty := by
    by_contra he
    have hi (a : K) (ha : a ∈ p.val) : Inseparable x (g a) :=
      (specializes_iff_mem_closure.mpr (by
        by_contra h
        exact he ⟨a, ha, h⟩)).inseparable
    exact hn p fun a ha b hb ↦ (hi a ha).symm.trans (hi b hb)
  obtain ⟨q, hq, hs⟩ := p.trim (isClosed_closure.isOpen_compl.preimage hg) h
  exact ⟨q, hq, fun _ h ↦ hs h⟩

omit [CompactSpace K] [R0Space X] in
private theorem meet_all {p : Cut T} (hg : Continuous g) {I : Type}
    {x : I → X} (hx : ∀ i, p.Persistent g (x i))
    {U : I → Set X} (ho : ∀ i, IsOpen (U i)) (hm : ∀ i, x i ∈ U i) (s : Finset I) :
    ∃ q ≤ p, ∀ i ∈ s, ∀ b ∈ q.val, g b ∈ U i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨p, le_rfl, by simp⟩
  | @insert i s _ ih =>
    obtain ⟨q, hq, hs⟩ := ih
    obtain ⟨r, hr, h⟩ := q.trim ((ho i).preimage hg) (hx i (U i) (ho i) (hm i) q hq)
    refine ⟨r, hr.trans hq, fun j hj b hb ↦ ?_⟩
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact h hb
    · exact hs j hj b (hr hb)

private theorem finite_dimensional [Nonempty (Cut T)] (hf : FiniteDimensionalSpace X)
    (hg : Continuous g) (hn : ∀ C : Conditions.{u, u} g, Nonempty C.P → False) :
    ∃ p : Cut T, Constant g p := by
  by_contra! hb
  obtain ⟨d, hdim⟩ := hf.out
  have step (p : Cut T) : ∃ (q : Cut T) (x : X), q ≤ p ∧ q.Persistent g x ∧
      x ∈ g '' p.val ∧ ∀ b ∈ q.val, g b ∉ closure {x} := by
    obtain ⟨r, hr, a, ha, hx⟩ := persistent hn p
    obtain ⟨q, hq, h⟩ := remove hg hb r (g a)
    exact ⟨q, g a, hq.trans hr, hx.mono hq, mem_image_of_mem _ (hr ha), h⟩
  choose next x hl hp hx hout using step
  let f : ℕ → Cut T := Nat.rec (Classical.arbitrary _) (fun _ p ↦ next p)
  have hle : Antitone f := antitone_nat_of_succ_le fun i ↦ hl _
  let y (i : Fin (d + 2)) := x (f i)
  let B (i : Fin (d + 2)) := closure ({y i} : Set X)
  have hdis {i j : Fin (d + 2)} (hij : i < j) : Disjoint (B i) (B j) := by
    obtain ⟨a, ha, he⟩ := hx (f j)
    apply disjoint_closures
    rw [show y j = g a from he.symm]
    exact hout (f i) _ (hle (Nat.succ_le_of_lt hij) ha)
  obtain ⟨U, hu, hs, he⟩ := Escape.expand hdim B (fun _ ↦ isClosed_closure)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hdis fun h ↦ (hdis h).symm)
  have hyp (i : Fin (d + 2)) : (f (d + 2)).Persistent g (y i) :=
    (hp (f i)).mono (hle (Nat.succ_le_of_lt i.isLt))
  obtain ⟨r, _, hr⟩ := meet_all hg hyp hu (fun i ↦ hs i (subset_closure rfl)) Finset.univ
  obtain ⟨a, ha⟩ := r.property.2.1
  exact he (g a) fun i ↦ hr i (Finset.mem_univ _) a ha

omit [CompactSpace K] in
private theorem avoid_piece {A : Set X} [ZeroDimensionalSpace A]
    (hg : Continuous g) (hb : ∀ p : Cut T, ¬Constant g p)
    (p : Cut T) : ∃ q ≤ p, ∀ r ≤ q, ∀ a ∈ r.val, r.Persistent g (g a) → g a ∉ A := by
  by_contra! hn
  obtain ⟨q, hq, a, _, ha, haA⟩ := hn p le_rfl
  obtain ⟨r, hr, hs⟩ := remove hg hb q (g a)
  obtain ⟨s, hs', b, hsb, he, hbA⟩ := hn r (hr.trans hq)
  have hne : ¬Inseparable (g a) (g b) :=
    fun h ↦ hs b (hs' hsb) (specializes_iff_mem_closure.mp h.specializes)
  obtain ⟨C, hc, hy, hz⟩ := PfaPseudoradial.exists_clopen
    (a := ⟨g a, haA⟩) (b := ⟨g b, hbA⟩) hne
  obtain ⟨U, hu, huC⟩ := isOpen_induced_iff.mp hc.isOpen
  obtain ⟨V, hv, hvC⟩ := isOpen_induced_iff.mp hc.compl.isOpen
  have hau : g a ∈ U := show (⟨g a, haA⟩ : A) ∈ Subtype.val ⁻¹' U from huC ▸ hy
  have hbv : g b ∈ V := show (⟨g b, hbA⟩ : A) ∈ Subtype.val ⁻¹' V from hvC ▸ hz
  obtain ⟨t, ht, htu⟩ := s.trim (hu.preimage hg) (ha U hu hau s (hs'.trans hr))
  obtain ⟨d, hd, hdv⟩ := t.trim (hv.preimage hg) (he V hv hbv t ht)
  obtain ⟨e, he, z, hez, _, hzA⟩ := hn d (hd.trans (ht.trans (hs'.trans (hr.trans hq))))
  have h₁ : (⟨g z, hzA⟩ : A) ∈ Subtype.val ⁻¹' U := htu (hd (he hez))
  have h₂ : (⟨g z, hzA⟩ : A) ∈ Subtype.val ⁻¹' V := hdv (he hez)
  rw [huC] at h₁
  rw [hvC] at h₂
  exact h₂ h₁

private theorem countable_dimensional [Nonempty (Cut T)] (hd : CountableDimensionalSpace X)
    (hg : Continuous g) (hn : ∀ C : Conditions.{u, u} g, Nonempty C.P → False) :
    ∃ p : Cut T, Constant g p := by
  by_contra! hb
  obtain ⟨A, ha, hz⟩ := hd.out
  choose next hl hout using fun n ↦ avoid_piece (A := A n) hg hb
  let f : ℕ → Cut T := Nat.rec (Classical.arbitrary _) next
  have hle : Antitone f := antitone_nat_of_succ_le fun i ↦ hl _ _
  obtain ⟨p, hp⟩ := lower (J := ℕ) (by simp) f hle.directed_ge
  obtain ⟨r, hr, a, ha', hx⟩ := persistent hn p
  obtain ⟨n, hm⟩ := mem_iUnion.mp (show g a ∈ ⋃ n, A n by rw [ha]; exact mem_univ _)
  exact hout n (f n) r (hr.trans (hp (n + 1))) a ha' hx hm

end Cut

/-- A map to a countably tight R₀ space in either dimension class admits
small tests on each nonempty closed set of a compact Hausdorff domain. -/
theorem tests [CompactSpace K] [RegularSpace K] [CountablyTightSpace X] [R0Space X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (hg : Continuous g) (ht : IsClosed T) (hn : T.Nonempty) :
    Tests (fun a b ↦ Inseparable (g a) (g b)) T := by
  have := Cut.base ht hn
  have hno (C : Conditions.{u, u} g) (he : Nonempty C.P) := no_conditions hd hp hc hg C
  have he : ∃ p : Cut T, Cut.Constant g p := hd.elim
    (fun hf ↦ Cut.finite_dimensional hf hg hno) (fun hz ↦ Cut.countable_dimensional hz hg hno)
  obtain ⟨p, he⟩ := he
  obtain ⟨a, ha⟩ := p.property.2.1
  obtain ⟨U, hu, hpe⟩ := p.property.2.2
  have hs (i) : U i ∈ 𝓝 a :=
    (hu i).mem_nhds (mem_iInter.mp (show a ∈ T ∩ ⋂ i, U i from hpe ▸ ha).2 i)
  choose N hn hc hsub using fun i ↦ exists_mem_nhds_isClosed_subset (hs i)
  refine ⟨a, p.sub ha, fun i ↦ interior (N i),
    fun i ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (hn i)⟩, fun b hb hm ↦ he a ha b ?_⟩
  rw [hpe]
  exact ⟨hb, mem_iInter.mpr fun i ↦ hsub i (closure_minimal interior_subset (hc i) (hm i))⟩

end TopologyByExample.OrdinalCopies
