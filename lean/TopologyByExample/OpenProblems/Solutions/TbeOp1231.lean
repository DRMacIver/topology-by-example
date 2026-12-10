/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Logic.Equiv.Nat

/-!
# Ntantu's compact-covering problem

Suppose Baire space maps continuously onto the Vietoris hyperspace of nonempty compact sets
of a Tychonoff space X. The codes of singletons map continuously onto X. Pairs of such codes
form a second-countable space, so countably many continuous functions separate the points
of X and give a continuous injection into the Hilbert cube.

Use each Baire sequence to code both a compact set K and a point of Cantor space. The
latter maps to the Hilbert cube. The codes for which the cube value lies in the image
of K form a closed set Z. The same closed-graph argument after restriction to any
closed subset of X shows that the resulting map from Z to X is continuous. Retract
Baire space onto Z. For each nonempty compact K, fixing one of its codes leaves a closed
subset of Cantor space mapping onto K. The retraction fixes every point of that compact lift.

Source: I. Ntantu, problem 26, *Topology Proceedings* 11 (1986), 418.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Ntantu

abbrev B := ℕ → ℕ
abbrev H := ℕ → unitInterval
abbrev C := ℕ → Bool
abbrev K (X : Type) [TopologicalSpace X] :=
  {k : VietorisHyperspace X // IsCompact k.val}

variable {X : Type} [TopologicalSpace X]

theorem upper {f : B → K X} (hf : Continuous f) {U : Set X} (hU : IsOpen U) :
    IsOpen {a : B | (f a).val.val ⊆ U} := by
  have ho : IsOpen {k : VietorisHyperspace X | k.val ⊆ U} :=
    TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
  exact (ho.preimage continuous_subtypeVal).preimage hf

/-- Codes of singletons give a countable separating family on the original space. -/
theorem cube_injection [T35Space X] {f : B → K X} (hf : Continuous f) (hs : Surjective f) :
    ∃ e : X → H, Continuous e ∧ Injective e := by
  classical
  let S := {a : B | ∃ x : X, (f a).val.val = {x}}
  let q (a : S) := a.property.choose
  have hq (a : S) : (f a.val).val.val = {q a} := a.property.choose_spec
  have hcq : Continuous q := by
    apply continuous_def.mpr
    intro U hU
    convert (upper hf hU).preimage
      (continuous_subtypeVal : Continuous (Subtype.val : S → B)) using 1
    ext a
    simp [hq]
  have hsq : Surjective q := by
    intro x
    obtain ⟨a, ha⟩ := hs ⟨⟨{x}, isClosed_singleton, singleton_nonempty _⟩, isCompact_singleton⟩
    have h : (f a).val.val = {x} := by rw [ha]
    exact ⟨⟨a, x, h⟩, singleton_injective ((hq ⟨a, x, h⟩).symm.trans h)⟩
  let P := {p : S × S | q p.1 ≠ q p.2}
  let F := C(X, unitInterval)
  let V (g : F) := {p : S × S | g (q p.1) ≠ g (q p.2)}
  have ho (g : F) : IsOpen (V g) :=
    (isClosed_eq (g.continuous.comp (hcq.comp continuous_fst))
      (g.continuous.comp (hcq.comp continuous_snd))).isOpen_compl
  have hcover : P ⊆ ⋃ g : F, V g := by
    intro p hp
    obtain ⟨g, hc, hg⟩ := separatesPoints_continuous_of_t35Space_Icc hp
    exact mem_iUnion.mpr ⟨⟨g, hc⟩, hg⟩
  obtain ⟨d, hd, hh⟩ := (IsLindelof.of_coe (s := P)).elim_countable_subcover V ho hcover
  obtain ⟨v, hv⟩ := countable_iff_exists_subset_range.mp hd
  refine ⟨fun x i ↦ v i x, continuous_pi fun i ↦ (v i).continuous, ?_⟩
  intro x y he
  by_contra hxy
  obtain ⟨p, rfl⟩ := hsq x
  obtain ⟨r, rfl⟩ := hsq y
  obtain ⟨g, hg, hne⟩ := mem_iUnion₂.mp (hh (show (p, r) ∈ P from hxy))
  obtain ⟨i, rfl⟩ := hv hg
  exact hne (congrFun he i)

section

variable {T : Type} [TopologicalSpace T]
  {f : B → K X} {e : X → H} {a : T → B} {v : T → H}

def incidence (f : B → K X) (e : X → H) (a : T → B) (v : T → H) (Z : Set X) :=
  {t : T | ∃ x ∈ (f (a t)).val.val, x ∈ Z ∧ e x = v t}

/-- The graph remains closed when the possible values are restricted to any closed set. -/
theorem closed_incidence (hf : Continuous f) (he : Continuous e)
    (ha : Continuous a) (hv : Continuous v) {Z : Set X} (hZ : IsClosed Z) :
    IsClosed (incidence f e a v Z) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro t ht
  let k := (f (a t)).val.val
  have hk : IsCompact (e '' (k ∩ Z)) := ((f (a t)).property.inter_right hZ).image he
  have hnot : v t ∉ e '' (k ∩ Z) := by
    rintro ⟨x, ⟨hx, hz⟩, h⟩
    exact ht ⟨x, hx, hz, h⟩
  obtain ⟨W, hW, hWc, hdis⟩ := exists_mem_nhds_isClosed_subset
    (hk.isClosed.isOpen_compl.mem_nhds hnot)
  let U := Zᶜ ∪ (e ⁻¹' W)ᶜ
  have hU : IsOpen U := hZ.isOpen_compl.union (hWc.preimage he).isOpen_compl
  have hsub : k ⊆ U := by
    intro x hx
    by_cases hz : x ∈ Z
    · exact Or.inr fun hw ↦ hdis hw ⟨x, ⟨hx, hz⟩, rfl⟩
    · exact Or.inl hz
  have hN := ((upper hf hU).preimage ha).mem_nhds hsub
  filter_upwards [hN, hv.continuousAt hW] with t' ht' hv'
  rintro ⟨x, hx, hz, hh⟩
  exact (ht' hx).elim (fun h ↦ h hz) (fun h ↦ h (show e x ∈ W by rw [hh]; exact hv'))

/-- A code in the incidence graph determines one point, continuously in the code. -/
theorem continuous_choice (hf : Continuous f) (he : Continuous e) (hinj : Injective e)
    (ha : Continuous a) (hv : Continuous v) :
    ∃ g : incidence f e a v univ → X, Continuous g ∧
      ∀ t, g t ∈ (f (a t.val)).val.val ∧ e (g t) = v t.val := by
  classical
  let g (t : incidence f e a v univ) := t.property.choose
  have hg (t) : g t ∈ (f (a t.val)).val.val ∧ e (g t) = v t.val :=
    ⟨t.property.choose_spec.1, t.property.choose_spec.2.2⟩
  refine ⟨g, continuous_iff_isClosed.mpr ?_, hg⟩
  intro Z hZ
  convert (closed_incidence hf he ha hv hZ).preimage
    (continuous_subtypeVal : Continuous (Subtype.val : incidence f e a v univ → T)) using 1
  ext t
  constructor
  · intro h
    exact ⟨g t, (hg t).1, h, (hg t).2⟩
  · rintro ⟨x, _, hZx, hx⟩
    change g t ∈ Z
    rwa [hinj ((hg t).2.trans hx.symm)]

end

def address (t : B) : B := fun n ↦ (Equiv.boolProdNatEquivNat.symm (t n)).2
def bits (t : B) : C := fun n ↦ (Equiv.boolProdNatEquivNat.symm (t n)).1
def zip (a : B) (b : C) : B := fun n ↦ Equiv.boolProdNatEquivNat (b n, a n)

theorem address_zip (a : B) (b : C) : address (zip a b) = a := by
  funext n; simp [address, zip]

theorem bits_zip (a : B) (b : C) : bits (zip a b) = b := by
  funext n; simp [bits, zip]

theorem continuous_address : Continuous address :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := fun x : ℕ ↦
    (Equiv.boolProdNatEquivNat.symm x).2)).comp (continuous_apply n)

theorem continuous_bits : Continuous bits :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := fun x : ℕ ↦
    (Equiv.boolProdNatEquivNat.symm x).1)).comp (continuous_apply n)

theorem continuous_zip (a : B) : Continuous (zip a) :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := fun x : Bool ↦
    Equiv.boolProdNatEquivNat (x, a n))).comp (continuous_apply n)

/-- Retraction preserves each compact set of codes that lifts a given compact set of X. -/
theorem compact_covering [T35Space X]
    {f : B → K X} (hf : Continuous f) (hs : Surjective f) :
    ∃ g : B → X, IsCompactCoveringMap g := by
  classical
  obtain ⟨e, he, hinj⟩ := cube_injection hf hs
  let v := cantorToHilbert ∘ bits
  have hv : Continuous v := cantorToHilbert_continuous.comp continuous_bits
  let Z := incidence f e address v univ
  have hcZ : IsClosed Z := closed_incidence hf he continuous_address hv isClosed_univ
  have inZ (a : B) (b : C) (x : X) (hx : x ∈ (f a).val.val)
      (hb : cantorToHilbert b = e x) : zip a b ∈ Z :=
    ⟨x, by rwa [address_zip], mem_univ _, by simp [v, bits_zip, hb]⟩
  have hnZ : Z.Nonempty := by
    let a : B := fun _ ↦ 0
    obtain ⟨x, hx⟩ := (f a).val.property.2
    obtain ⟨b, hb⟩ := cantorToHilbert_surjective (e x)
    exact ⟨_, inZ a b x hx hb⟩
  obtain ⟨r, hr, _, hrc⟩ := PiNat.exists_retraction_subtype_of_isClosed hcZ hnZ
  obtain ⟨g, hgc, hg⟩ := continuous_choice hf he hinj continuous_address hv
  let G := g ∘ r
  have eval (a : B) (b : C) (x : X) (hx : x ∈ (f a).val.val)
      (hb : cantorToHilbert b = e x) : G (zip a b) = x := by
    let t : Z := ⟨_, inZ a b x hx hb⟩
    have heq : G (zip a b) = g t := congrArg g (hr t)
    exact heq.trans (hinj ((hg t).2.trans (by simp [t, v, bits_zip, hb])))
  refine ⟨G, hgc.comp hrc, ?_, ?_⟩
  · intro x
    obtain ⟨a, ha⟩ := hs ⟨⟨{x}, isClosed_singleton, singleton_nonempty _⟩, isCompact_singleton⟩
    obtain ⟨b, hb⟩ := cantorToHilbert_surjective (e x)
    exact ⟨_, eval a b x (by rw [ha]; exact mem_singleton x) hb⟩
  · intro k hk
    rcases k.eq_empty_or_nonempty with rfl | hkn
    · exact ⟨∅, isCompact_empty, image_empty _⟩
    obtain ⟨a, ha⟩ := hs ⟨⟨k, hk.isClosed, hkn⟩, hk⟩
    let s := cantorToHilbert ⁻¹' (e '' k)
    have hsc : IsCompact s :=
      ((hk.image he).isClosed.preimage cantorToHilbert_continuous).isCompact
    refine ⟨zip a '' s, hsc.image (continuous_zip a), Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨_, ⟨b, ⟨x, hx, heq⟩, rfl⟩, rfl⟩
      rwa [eval a b x (by rwa [ha]) heq.symm]
    · intro x hx
      obtain ⟨b, hb⟩ := cantorToHilbert_surjective (e x)
      exact ⟨zip a b, ⟨b, ⟨x, hx, hb.symm⟩, rfl⟩, eval a b x (by rwa [ha]) hb⟩

end TopologyByExample.OpenProblems.Solutions.Ntantu

end

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Every Tychonoff space with Baire-parametrized compact hyperspace is a compact-covering
image of Baire space. -/
theorem TbeOp1231.proved :
    PearlTopologyProceedings1.PearlP26HyperspaceCompactImageOfBaireCompCov := by
  intro X _ hX
  rintro ⟨f, hf, hs⟩
  exact Ntantu.compact_covering hf hs

end TopologyByExample.OpenProblems.Solutions
