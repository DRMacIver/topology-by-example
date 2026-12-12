/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPairedWedge
public import TopologyByExample.Wip.FiniteT0FastWedgeRow
public import TopologyByExample.Wip.FiniteT0FastRigidSemi
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Wedges of spaces with the fixed-point property

The first summand supplies an infinite nonabelian fundamental group.
The second has torsion in homology and either is simply connected or
has torsion in its fundamental group. Homology in positive degrees
splits, while the fixed-point property passes to the wedge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedWedge

open Wedge Set CWComplexes Pi1Cert PerfectWedge FiniteT0

variable {T X Y : Type} [TopologicalSpace T] [TopologicalSpace X] [TopologicalSpace Y]
    {U V : Set T} {p : T}

private theorem split_sub (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R T (n + 1)) ↔
      Subsingleton (SingularHomology R X (n + 1)) ∧
      Subsingleton (SingularHomology R Y (n + 1)) := by
  rw [(PerfectWedge.split h a b R n).toEquiv.subsingleton_congr]
  constructor
  · intro ht
    exact ⟨⟨fun x y ↦ congrArg Prod.fst (ht.elim (x, 0) (y, 0))⟩,
      ⟨fun x y ↦ congrArg Prod.snd (ht.elim (0, x) (0, y))⟩⟩
  · rintro ⟨_, _⟩
    infer_instance

variable [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y]

private theorem rational (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    RationallyAcyclicSpace T ↔ RationallyAcyclicSpace X ∧ RationallyAcyclicSpace Y := by
  constructor
  · intro ht
    have aux (n : ℕ) (hn : 1 ≤ n) : Subsingleton (SingularHomology ℚ X n) ∧
        Subsingleton (SingularHomology ℚ Y n) := by
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
      exact (split_sub h a b ℚ m).mp (ht.vanish _ hn)
    exact ⟨⟨inferInstance, fun n hn ↦ (aux n hn).1⟩, ⟨inferInstance, fun n hn ↦ (aux n hn).2⟩⟩
  · rintro ⟨hx, hy⟩
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    exact (split_sub h a b ℚ m).mpr ⟨hx.vanish _ hn, hy.vanish _ hn⟩

/-- Homotopy coordinates for this class of wedges. -/
@[expose] def combine (l r : HomotopyValues) : HomotopyValues :=
  ⟨false, false, false, false, r.simplyConnected && l.torsionFreeFundamentalGroup, false,
    l.rationallyAcyclic && r.rationallyAcyclic, false,
    l.trivialFirstHomology && r.trivialFirstHomology⟩

theorem agrees (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    {l r : HomotopyValues} (hx : l.Agrees X) (hy : r.Agrees Y)
    (na : l.abelianFundamentalGroup = false) (nf : l.finiteFundamentalGroup = false)
    (ns : r.aspherical = false) (nt : r.torsionFreeHomology = false)
    (grp : r.simplyConnected = true ∨ r.torsionFreeFundamentalGroup = false) :
    (combine l r).Agrees T := by
  have hu := hx.of_homotopyEquiv a.toHomotopyEquiv
  have hv := hy.of_homotopyEquiv b.toHomotopyEquiv
  have nab : ¬ AbelianFundamentalGroupSpace T := fun ht ↦
    Bool.false_ne_true (na.symm.trans (hu.abelianFundamentalGroup.mp (h.abelian_left ht)))
  have nth : ¬ TorsionFreeHomologySpace T := fun ht ↦ Bool.false_ne_true
    (nt.symm.trans (hy.torsionFreeHomology.mp ((torsion h a b).mp ht).2))
  have nh : TrivialFirstHomologySpace T ↔ (l.trivialFirstHomology = true ∧
      r.trivialFirstHomology = true) := by
    rw [← hx.trivialFirstHomology, ← hy.trivialFirstHomology]
    exact ⟨fun ht ↦ ⟨⟨((split_sub h a b ℤ 0).mp ht.out).1⟩,
      ⟨((split_sub h a b ℤ 0).mp ht.out).2⟩⟩,
      fun ⟨u, v⟩ ↦ ⟨(split_sub h a b ℤ 0).mpr ⟨u.out, v.out⟩⟩⟩
  refine ⟨iff_of_false (fun _ ↦ nab ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_false (fun _ ↦ Bool.false_ne_true (ns.symm.trans
      (hv.aspherical.mp h.asphericalSpace_right))) Bool.false_ne_true,
    iff_of_false nab Bool.false_ne_true,
    iff_of_false (fun ht ↦ Bool.false_ne_true (nf.symm.trans
      (hu.finiteFundamentalGroup.mp (h.finite_left ht)))) Bool.false_ne_true,
    ?_, ?_, (rational h a b).trans ((and_congr hx.rationallyAcyclic hy.rationallyAcyclic).trans
      (by simp [combine])), iff_of_false nth Bool.false_ne_true, ?_⟩
  · have := a.symm.surjective.pathConnectedSpace a.symm.continuous
    by_cases sc : r.simplyConnected = true
    · have := hv.simplyConnected.mpr sc
      let e := (MulEquiv.ofBijective _ h.bijective_incl).symm
      let f := MulEquiv.refl (FundamentalGroup U ⟨p, h.mem_left⟩)
      exact (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans
        ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans
          (hu.torsionFreeFundamentalGroup.trans (by simp [combine, sc])))
    exact iff_of_false (fun ht ↦ Bool.false_ne_true ((grp.resolve_left sc).symm.trans
      (hv.torsionFreeFundamentalGroup.mp (h.symm.torsionFree_left ht)))) (by simp [combine, sc])
  · apply iff_of_false _ Bool.false_ne_true
    intro ht
    apply nth
    exact acyclic_torsionFreeHomology
  · simpa only [combine, Bool.and_eq_true] using nh

variable [PartialOrder T] [Topology.IsUpperSet T]

omit [PathConnectedSpace T] in
private theorem cross (h : IsOpenWedge U V p) (x : T) (hx : x ∈ U) (y : T) (hy : y ∈ V)
    (hxy : x ≤ y) : x ≤ p ∧ p ≤ y := by
  have hU := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have := h.eq_of_mem_of_mem (hU hxy hx) hy
  exact this ▸ And.intro hxy le_rfl

omit [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y] in
theorem fixed_iff (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    FixedPointProperty T ↔ FixedPointProperty X ∧ FixedPointProperty Y := by
  have hall (x : T) : x ∈ U ∪ V := h.union_eq.symm ▸ mem_univ x
  rw [fixedPointProperty_wedge_iff h.mem_left h.mem_right hall (cross h) (cross h.symm),
    ← fixedPointProperty_iff, ← fixedPointProperty_iff,
    Homeomorph.fixedPointProperty_iff a, Homeomorph.fixedPointProperty_iff b]

omit [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y] in
theorem fixed (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    (hx : FixedPointProperty X) (hy : FixedPointProperty Y) : FixedPointProperty T := by
  exact (fixed_iff h a b).mpr ⟨hx, hy⟩

assert_standard_axioms fixed
assert_standard_axioms agrees

end TopologyByExample.FinitePoset.FixedWedge
