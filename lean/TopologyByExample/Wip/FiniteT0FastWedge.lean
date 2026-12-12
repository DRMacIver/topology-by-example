/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.AsphericalUnionVanKampen
public import TopologyByExample.Wip.FiniteT0FullWedgeAspherical
public import TopologyByExample.Wip.FiniteT0FullWedgeHomology
public import TopologyByExample.Wip.FiniteT0FullHomologyCertValues

/-!
# Homotopy coordinates of wedges with an acyclic summand

For an open wedge with a simply connected right summand, the retraction to
the left summand induces an isomorphism of fundamental groups. The composite
with inclusion acts as the identity on loops in each open set, which suffice
by the generation part of van Kampen.

Without simple connectivity, both summand groups still embed by retraction.
An infinite group in one summand and noncommutativity and torsion in the other
then determine the three group properties. In both cases acyclicity of the
left summand lets us read homology from the right.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set

namespace TopologyByExample.Wedge.IsOpenWedge

variable {X : Type} [TopologicalSpace X] {A B : Set X} {p : X}

private theorem routeIn [PathConnectedSpace A] (hp : p ∈ A) {x : X} (hx : x ∈ A) :
    ∃ γ : Path p x, range γ ⊆ A := by
  refine ⟨(PathConnectedSpace.somePath (⟨p, hp⟩ : A) ⟨x, hx⟩).map continuous_subtypeVal, ?_⟩
  rintro _ ⟨t, rfl⟩
  exact (PathConnectedSpace.somePath (⟨p, hp⟩ : A) ⟨x, hx⟩ t).property

private theorem route [PathConnectedSpace A] [PathConnectedSpace B] (h : IsOpenWedge A B p)
    (x : X) : ∃ γ : Path p x, (x ∈ A → range γ ⊆ A) ∧ (x ∈ B → range γ ⊆ B) := by
  by_cases ha : x ∈ A
  · by_cases hb : x ∈ B
    · obtain rfl := h.eq_of_mem_of_mem ha hb
      exact ⟨Path.refl x, fun _ _ ⟨_, e⟩ ↦ e ▸ ha, fun _ _ ⟨_, e⟩ ↦ e ▸ hb⟩
    obtain ⟨γ, hγ⟩ := routeIn h.mem_left ha
    exact ⟨γ, fun _ ↦ hγ, fun hb' ↦ (hb hb').elim⟩
  obtain ⟨γ, hγ⟩ := routeIn h.mem_right (h.mem_right_of_notMem_left ha)
  exact ⟨γ, fun ha' ↦ (ha ha').elim, fun _ ↦ hγ⟩

private theorem liftLoop (hp : p ∈ A) (γ : Path p p) (hγ : range γ ⊆ A) :
    ∃ g : FundamentalGroup A ⟨p, hp⟩, FundamentalGroup.map (incl A) ⟨p, hp⟩ g =
      .of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) := by
  let δ : Path (⟨p, hp⟩ : A) ⟨p, hp⟩ :=
    { toFun := fun t ↦ ⟨γ t, hγ ⟨t, rfl⟩⟩
      continuous_toFun := by fun_prop
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  refine ⟨FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk δ), ?_⟩
  apply End.ext
  change Path.Homotopic.Quotient.mk (δ.map continuous_subtypeVal) = _
  congr 1

theorem leftInverse_incl (h : IsOpenWedge A B p) (a : A) :
    Function.LeftInverse (FundamentalGroup.mapOfEq h.retraction (h.retraction_incl a))
      (FundamentalGroup.map (incl A) a) := by
  intro ⟨q⟩
  refine Quotient.inductionOn q fun γ ↦ ?_
  erw [FundamentalGroup.mapOfEq_apply]
  apply congrArg End.of
  apply Quotient.sound
  refine ⟨(Path.Homotopy.refl γ).cast ?_ rfl⟩
  ext t
  exact congrArg Subtype.val (h.retraction_incl (γ t)).symm

open CWComplexes

theorem abelian_left (h : IsOpenWedge A B p) (hx : AbelianFundamentalGroupSpace X) :
    AbelianFundamentalGroupSpace A := by
  refine ⟨fun x g k ↦ (h.leftInverse_incl x).injective ?_⟩
  rw [map_mul, map_mul, hx.out]

theorem finite_left (h : IsOpenWedge A B p) (hx : FiniteFundamentalGroupSpace X) :
    FiniteFundamentalGroupSpace A := by
  refine ⟨fun x ↦ ?_⟩
  have := hx.out (incl A x)
  exact Finite.of_injective _ (h.leftInverse_incl x).injective

theorem torsionFree_left (h : IsOpenWedge A B p) (hx : TorsionFreeFundamentalGroupSpace X) :
    TorsionFreeFundamentalGroupSpace A := by
  refine ⟨fun x g n hn hg ↦ (h.leftInverse_incl x).injective ?_⟩
  rw [map_one]
  exact hx.out _ _ n hn (by rw [← map_pow, hg, map_one])

/-- Inclusion of the first summand induces an isomorphism when the second is simply connected. -/
theorem bijective_incl [PathConnectedSpace A] [SimplyConnectedSpace B]
    (h : IsOpenWedge A B p) :
    Function.Bijective (FundamentalGroup.map (incl A) ⟨p, h.mem_left⟩) := by
  let a : A := ⟨p, h.mem_left⟩
  let i : FundamentalGroup A a →* FundamentalGroup X p := FundamentalGroup.map (incl A) a
  let r : FundamentalGroup X p →* FundamentalGroup A a :=
    FundamentalGroup.mapOfEq h.retraction (h.retraction_incl a)
  have left : Function.LeftInverse r i := h.leftInverse_incl a
  have right : i.comp r = MonoidHom.id (FundamentalGroup X p) := by
    apply AsphericalUnion.fundamentalGroup_hom_ext_of_cover h.isOpen_left h.isOpen_right
      h.union_eq h.route
    · intro γ hγ
      obtain ⟨g, hg⟩ := liftLoop h.mem_left γ hγ
      erw [← hg]
      exact congrArg i (left g)
    · intro γ hγ
      obtain ⟨g, hg⟩ := liftLoop h.mem_right γ hγ
      erw [← hg, Subsingleton.elim g 1, map_one, map_one]
  exact ⟨left.injective, fun g ↦ ⟨r g, DFunLike.congr_fun right g⟩⟩

/-- An acyclic left summand does not change the homology of the right one. -/
def homologyRight [PathConnectedSpace X] [PathConnectedSpace B] (h : IsOpenWedge A B p)
    (R : Type) [CommRing R] (vanish : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R A n))
    (n : ℕ) : SingularHomology R X n ≃ₗ[R] SingularHomology R B n := by
  cases n with
  | zero =>
    exact (pathConnectedSingularHomologyZeroEquiv (X := X) R).trans
      (pathConnectedSingularHomologyZeroEquiv (X := B) R).symm
  | succ n =>
    letI : Unique (SingularHomology R A (n + 1)) :=
      ⟨⟨0⟩, fun x ↦ (vanish (n + 1) (Nat.succ_pos n)).elim x _⟩
    exact (h.singularHomologyEquiv R n).symm.trans LinearEquiv.uniqueProd

private theorem torsionFree_of_equiv {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : ∀ n, SingularHomology ℤ Y n ≃ₗ[ℤ] SingularHomology ℤ Z n)
    (hz : TorsionFreeHomologySpace Z) : TorsionFreeHomologySpace Y := by
  refine ⟨fun n x k hk hx ↦ (e n).injective ?_⟩
  rw [map_zero]
  exact hz.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

open FinitePoset FinitePoset.Pi1Cert

/-- Attach the homology calculation to the five homotopy group coordinates. -/
private theorem agrees_of_groups [PathConnectedSpace X] [PathConnectedSpace B]
    (h : IsOpenWedge A B p) (hA : AcyclicSpace A)
    {b : HomotopyValues} (hb : b.Agrees B) {sc asp ab fin tf : Bool}
    (hs : SimplyConnectedSpace X ↔ sc = true) (hp : AsphericalSpace X ↔ asp = true)
    (ha : AbelianFundamentalGroupSpace X ↔ ab = true)
    (hf : FiniteFundamentalGroupSpace X ↔ fin = true)
    (ht : TorsionFreeFundamentalGroupSpace X ↔ tf = true) :
    ({ b with
       simplyConnected := sc, aspherical := asp, abelianFundamentalGroup := ab,
       finiteFundamentalGroup := fin, torsionFreeFundamentalGroup := tf } :
        HomotopyValues).Agrees X := by
  let z := h.homologyRight ℤ hA.vanish
  let q := h.homologyRight ℚ (acyclic_rationallyAcyclic (X := A)).vanish
  refine {
    simplyConnected := hs
    aspherical := hp
    abelianFundamentalGroup := ha
    finiteFundamentalGroup := hf
    torsionFreeFundamentalGroup := ht
    acyclic := Iff.trans ?_ hb.acyclic
    rationallyAcyclic := Iff.trans ?_ hb.rationallyAcyclic
    torsionFreeHomology := Iff.trans
      ⟨torsionFree_of_equiv (fun n ↦ (z n).symm), torsionFree_of_equiv z⟩ hb.torsionFreeHomology
    trivialFirstHomology := Iff.trans ?_ hb.trivialFirstHomology }
  · constructor
    · exact fun hx ↦ ⟨inferInstance, fun n hn ↦
        (z n).toEquiv.subsingleton_congr.mp (hx.vanish n hn)⟩
    · exact fun hy ↦ ⟨inferInstance, fun n hn ↦
        (z n).toEquiv.subsingleton_congr.mpr (hy.vanish n hn)⟩
  · constructor
    · exact fun hx ↦ ⟨inferInstance, fun n hn ↦
        (q n).toEquiv.subsingleton_congr.mp (hx.vanish n hn)⟩
    · exact fun hy ↦ ⟨inferInstance, fun n hn ↦
        (q n).toEquiv.subsingleton_congr.mpr (hy.vanish n hn)⟩
  · exact ⟨fun hx ↦ ⟨(z 1).toEquiv.subsingleton_congr.mp hx.out⟩,
      fun hy ↦ ⟨(z 1).toEquiv.subsingleton_congr.mpr hy.out⟩⟩

/-- Combine an acyclic space with a simply connected nonaspherical space. The fundamental
group comes from the first summand, the homology from the second. -/
theorem agrees (h : IsOpenWedge A B p)
    {a b : HomotopyValues} (ha : a.Agrees A) (hb : b.Agrees B)
    (hac : a.acyclic = true) (hsc : b.simplyConnected = true) (hasp : b.aspherical = false) :
    ({ b with
       simplyConnected := a.simplyConnected, aspherical := false,
       abelianFundamentalGroup := a.abelianFundamentalGroup,
       finiteFundamentalGroup := a.finiteFundamentalGroup,
       torsionFreeFundamentalGroup := a.torsionFreeFundamentalGroup } :
        HomotopyValues).Agrees X := by
  have hA := ha.acyclic.mpr hac
  have := hA.pathConnected
  have := hb.simplyConnected.mpr hsc
  have hj (x : X) : Joined p x := ⟨(h.route x).choose⟩
  have : PathConnectedSpace X := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  let e := (MulEquiv.ofBijective _ h.bijective_incl).symm
  let f := MulEquiv.refl (FundamentalGroup A ⟨p, h.mem_left⟩)
  apply h.agrees_of_groups hA hb
  · exact (simplyConnectedSpace_iff_of_mulEquiv e).trans
      ((simplyConnectedSpace_iff_of_mulEquiv f).symm.trans ha.simplyConnected)
  · exact iff_of_false (fun _ ↦ Bool.false_ne_true
      (hasp ▸ hb.aspherical.mp h.asphericalSpace_right)) Bool.false_ne_true
  · exact (abelianFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((abelianFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans ha.abelianFundamentalGroup)
  · exact (finiteFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((finiteFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans ha.finiteFundamentalGroup)
  · exact (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e).trans
      ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans
        ha.torsionFreeFundamentalGroup)

/-- Both fundamental groups embed. An infinite right group and a nonabelian left
group with torsion supply all the negative group coordinates. -/
theorem agrees_torsion [PathConnectedSpace B] (h : IsOpenWedge A B p)
    {a b : HomotopyValues} (ha : a.Agrees A) (hb : b.Agrees B)
    (hac : a.acyclic = true) (hasp : a.aspherical = false)
    (hab : a.abelianFundamentalGroup = false) (ht : a.torsionFreeFundamentalGroup = false)
    (hi : b.finiteFundamentalGroup = false) :
    ({ b with
       simplyConnected := false, aspherical := false, abelianFundamentalGroup := false,
       finiteFundamentalGroup := false, torsionFreeFundamentalGroup := false } :
        HomotopyValues).Agrees X := by
  have hA := ha.acyclic.mpr hac
  have := hA.pathConnected
  have hj (x : X) : Joined p x := ⟨(h.route x).choose⟩
  have : PathConnectedSpace X := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  have na : ¬ AbelianFundamentalGroupSpace X := fun hx ↦
    Bool.false_ne_true (hab.symm.trans (ha.abelianFundamentalGroup.mp (h.abelian_left hx)))
  apply h.agrees_of_groups hA hb
  · exact iff_of_false (fun _ ↦ na ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true
  · exact iff_of_false (fun _ ↦ Bool.false_ne_true
      (hasp.symm.trans (ha.aspherical.mp h.asphericalSpace_left))) Bool.false_ne_true
  · exact iff_of_false na Bool.false_ne_true
  · exact iff_of_false (fun hx ↦ Bool.false_ne_true
      (hi.symm.trans (hb.finiteFundamentalGroup.mp (h.symm.finite_left hx)))) Bool.false_ne_true
  · exact iff_of_false (fun hx ↦ Bool.false_ne_true
      (ht.symm.trans (ha.torsionFreeFundamentalGroup.mp (h.torsionFree_left hx))))
      Bool.false_ne_true

end TopologyByExample.Wedge.IsOpenWedge

namespace TopologyByExample.FinitePoset

namespace Code

variable {c k : Code}

/-- A mask is an upper set if each row outside it misses it. -/
def upperMask (c : Code) (m : ℕ) : Bool :=
  allIdx (fun i r ↦ bit m i || Nat.beq (Nat.land m r) 0) c.rows 0

theorem isUpperSet_of_upperMask {m : ℕ} (h : c.upperMask m = true) :
    IsUpperSet (↑(c.maskSet m) : Set c.Space) := by
  have hx := (allIdx_points (P := fun x : c.Space ↦ m.testBit x.val = true ∨
      m &&& c.row x.val = 0) fun x ↦ by
    simp only [bit_eq_testBit, Bool.or_eq_true, Nat.beq_eq]
    rfl).mp h
  intro x y hxy hxm
  simp only [Finset.mem_coe, mem_maskSet] at hxm ⊢
  apply (hx y).resolve_right
  intro hy
  have ht := congrArg (fun n : ℕ ↦ n.testBit x.val) hy
  simp [hxm, show (c.row y.val).testBit x.val = true from hxy] at ht

theorem agrees_of_embedding {m : ℕ} {e : List ℕ} (d : ComponentHomotopyData k)
    (he : c.embedCheck k e m = true) : d.values.Agrees (↑(c.maskSet m) : Set c.Space) := by
  obtain ⟨f, hf⟩ := exists_equiv_of_embedCheck he
  exact d.agrees.of_homeomorph ((finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv f hf).symm)

theorem wedge_of_masks {m n : ℕ} (p : c.Space)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val) :
    Wedge.IsOpenWedge (↑(c.maskSet m)) (↑(c.maskSet n)) p := by
  apply Wedge.isOpenWedge_of_isUpperSet (isUpperSet_of_upperMask hu) (isUpperSet_of_upperMask hv)
  · ext x
    have hx : x ∈ c.maskSet (m ||| n) := by rw [hcov, maskSet_full]; exact Finset.mem_univ _
    simpa [mem_maskSet] using hx
  · ext x
    have hx : x ∈ c.maskSet (m &&& n) ↔ x = p := by rw [hpt, maskSet_two_pow]; simp
    simpa [mem_maskSet] using hx

end Code

/-- Reuse both summand certificates to check all nine homotopy coordinates of a wedge. -/
def ComponentHomotopyData.ofWedge {c k l : Code} {m n : ℕ} {e f : List ℕ}
    (a : ComponentHomotopyData k) (b : ComponentHomotopyData l)
    (p : c.Space) (ha : c.embedCheck k e m = true) (hb : c.embedCheck l f n = true)
    (hu : c.upperMask m = true) (hv : c.upperMask n = true)
    (hcov : m ||| n = 2 ^ c.n - 1) (hpt : m &&& n = 2 ^ p.val)
    (hac : a.values.acyclic = true) (hsc : b.values.simplyConnected = true)
    (hasp : b.values.aspherical = false) : ComponentHomotopyData c :=
  ⟨_, (Code.wedge_of_masks p hu hv hcov hpt).agrees (Code.agrees_of_embedding a ha)
    (Code.agrees_of_embedding b hb) hac hsc hasp⟩

end TopologyByExample.FinitePoset
