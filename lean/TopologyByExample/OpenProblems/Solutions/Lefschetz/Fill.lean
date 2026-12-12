/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Basic

/-!
# Filling rational cycles globally and locally

Over a field we can choose preimages under a boundary operator linearly.
We use the singular homology of the whole space for the global choice, and
the null-homotopy of a smaller neighborhood in a larger one for the local
choice. In degree zero the required condition is vanishing augmentation.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open CategoryTheory Set Convexity

namespace TopologyByExample.Lefschetz

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_range {A B : Type*} [AddCommGroup A] [Module ℚ A]
    [AddCommGroup B] [Module ℚ B] (F : A →ₗ[ℚ] B) :
    ∃ L : B →ₗ[ℚ] A, ∀ b ∈ LinearMap.range F, F (L b) = b := by
  obtain ⟨S, hS⟩ := F.rangeRestrict.exists_rightInverse_of_surjective F.range_rangeRestrict
  refine ⟨S.comp F.range.subtype.leftInverse, fun b hb ↦ ?_⟩
  let v : F.range := ⟨b, hb⟩
  change F (S (F.range.subtype.leftInverse (F.range.subtype v))) = v.val
  rw [LinearMap.leftInverse_apply_of_inj
    (LinearMap.ker_eq_bot.mpr F.range.subtype_injective)]
  exact congrArg Subtype.val (LinearMap.congr_fun hS v)

/-- Paths from one base point to the images of all points fill augmented zero cycles. -/
private theorem fill_zero (f : C(X, Y)) (y : Y) (γ : ∀ x, Path y (f x))
    (c : Ch X 0) (hc : aug X c = 0) : concreteMapChain ℚ f 0 c ∈ (bd Y 0).range := by
  let p (s : Simplex X 0) := pathToSimplex (γ (s (.single 0)))
  let T : Ch X 0 →ₗ[ℚ] Ch Y 1 := Finsupp.lsum ℚ fun s ↦ Finsupp.lsingle (p s)
  have he : (bd Y 0).comp T = concreteMapChain ℚ f 0 -
      (Finsupp.lsingle (constSimplex 0 y)).comp (aug X) := by
    refine Finsupp.lhom_ext fun s r ↦ ?_
    have h₁ : (p s).comp (stdFaceMap (0 : Fin 2)) = f.comp s := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim t _
      rw [ht]
      simp [p, stdFaceMap, pathToSimplex, StdSimplex.map_single]
    have h₀ : (p s).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 y := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim t _
      rw [ht]
      simp [p, stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
    simp [T, bd, concreteBoundary_single, Fin.sum_univ_two, h₁, h₀, sub_eq_add_neg]
  refine ⟨T c, ?_⟩
  simpa [hc] using LinearMap.congr_fun he c

private abbrev K (X : Type u) [TopologicalSpace X] := concreteSingularChainComplex ℚ X

private theorem d_succ (n : ℕ) (c : Ch X (n + 1)) :
    (K X).d (n + 1) n c = bd X n c :=
  congrArg (fun g : (K X).X (n + 1) ⟶ (K X).X n ↦ g c)
    (concreteSingularChainComplex_d_succ ℚ X n)

private theorem concrete_zero (f : C(X, Y)) (n : ℕ)
    (hf : singularHomologyMap ℚ f n = 0) :
    HomologicalComplex.homologyMap (concreteSingularChainMap ℚ f) n = 0 := by
  have he := congrArg (fun φ ↦ HomologicalComplex.homologyMap φ n)
    (singularChainComplexIsoConcrete_naturality ℚ f)
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at he
  have hh : singularHomologyMap ℚ f n ≫ (singularHomologyIsoConcrete ℚ Y n).hom =
      (singularHomologyIsoConcrete ℚ X n).hom ≫
        HomologicalComplex.homologyMap (concreteSingularChainMap ℚ f) n := he
  apply (cancel_epi (singularHomologyIsoConcrete ℚ X n).hom).mp
  rw [← hh, hf, Limits.zero_comp, Limits.comp_zero]

private theorem fill_pos (f : C(X, Y)) (n : ℕ)
    (hf : singularHomologyMap ℚ f (n + 1) = 0)
    (c : Ch X (n + 1)) (hc : bd X n c = 0) :
    concreteMapChain ℚ f (n + 1) c ∈ (bd Y (n + 1)).range := by
  let m := n + 1
  let S := ShortComplex.mk ((K X).iCycles m) ((K X).d m n) ((K X).iCycles_d m n)
  have hs := S.exact_of_f_is_kernel ((K X).cyclesIsKernel m n (ChainComplex.next_nat_succ n))
  have hmem : c ∈ LinearMap.range S.f.hom := by
    rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hs]
    exact (d_succ n c).trans hc
  obtain ⟨z, hz⟩ := hmem
  change (K X).iCycles m z = c at hz
  let g := concreteSingularChainMap ℚ f
  let z' := HomologicalComplex.cyclesMap g m z
  have hz' : (K Y).homologyπ m z' = 0 := by
    have he := HomologicalComplex.homologyπ_naturality g m
    rw [show HomologicalComplex.homologyMap g m = 0 from concrete_zero f m hf,
      Limits.comp_zero] at he
    exact congrArg (fun a : (K X).cycles m ⟶ (K Y).homology m ↦ a z) he.symm
  let T := ShortComplex.mk ((K Y).toCycles (m + 1) m) ((K Y).homologyπ m)
    ((K Y).toCycles_comp_homologyπ (m + 1) m)
  have ht := T.exact_of_g_is_cokernel ((K Y).homologyIsCokernel (m + 1) m (ChainComplex.prev ℕ m))
  have hmem' : z' ∈ LinearMap.range T.f.hom := by
    rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker T).mp ht]
    exact hz'
  obtain ⟨w, hw⟩ := hmem'
  change (K Y).toCycles (m + 1) m w = z' at hw
  refine ⟨w, ?_⟩
  calc
    bd Y m w = (K Y).d (m + 1) m w := (d_succ m w).symm
    _ = (K Y).iCycles m ((K Y).toCycles (m + 1) m w) :=
      congrArg (fun a : (K Y).X (m + 1) ⟶ (K Y).X m ↦ a w) ((K Y).toCycles_i (m + 1) m).symm
    _ = (K Y).iCycles m z' := by rw [hw]
    _ = concreteMapChain ℚ f m ((K X).iCycles m z) :=
      congrArg (fun a : (K X).cycles m ⟶ (K Y).X m ↦ a z)
        (HomologicalComplex.cyclesMap_i g m)
    _ = _ := by rw [hz]

private theorem null_fill (f : C(X, Y)) (hh : f.Nullhomotopic) {n : ℕ}
    (c : Ch X n) (hc : Cycle c) : concreteMapChain ℚ f n c ∈ (bd Y n).range := by
  obtain ⟨y, h⟩ := hh
  cases n with
  | zero => exact fill_zero f y (fun x ↦ (h.some.evalAt x).symm) c hc
  | succ n =>
    refine fill_pos f n ?_ c hc
    rw [singularHomologyMap_congr_homotopic ℚ h]
    let a : C(X, PUnit.{u + 1}) := .const _ PUnit.unit
    let b : C(PUnit.{u + 1}, Y) := .const _ y
    rw [show ContinuousMap.const X y = b.comp a from rfl, singularHomologyMap_comp]
    have : Subsingleton (SingularHomology ℚ (PUnit.{u + 1}) (n + 1)) :=
      contractible_singularHomology_subsingleton ℚ (Nat.succ_pos n)
    have hz : singularHomologyMap ℚ a (n + 1) = 0 :=
      ModuleCat.hom_ext (LinearMap.ext fun _ ↦ Subsingleton.elim _ _)
    rw [hz, Limits.zero_comp]

/-- A rationally acyclic space admits linear fillings of all its augmented cycles. -/
theorem acyclic_fill [RationallyAcyclicSpace X] (n : ℕ) :
    ∃ L : Ch X n →ₗ[ℚ] Ch X (n + 1), ∀ c, Cycle c → bd X n (L c) = c := by
  obtain ⟨L, hL⟩ := lift_range (bd X n)
  refine ⟨L, fun c hc ↦ hL c ?_⟩
  suffices he : concreteMapChain ℚ (ContinuousMap.id X) n c ∈ (bd X n).range by
    simpa only [concreteMapChain_id, LinearMap.id_apply] using he
  cases n with
  | zero =>
    have := RationallyAcyclicSpace.pathConnected (X := X)
    let x := Classical.arbitrary X
    exact fill_zero _ x (fun y ↦ PathConnectedSpace.somePath x y) c hc
  | succ n =>
    have := RationallyAcyclicSpace.vanish (X := X) (n + 1) (Nat.succ_pos n)
    exact fill_pos _ n (ModuleCat.hom_ext (LinearMap.ext fun _ ↦ Subsingleton.elim _ _)) c hc

private theorem inc_injective (U : Set X) (n : ℕ) :
    Function.Injective (fun s : Simplex U n ↦ (mvInclUToX U).comp s) := by
  intro s t h
  apply ContinuousMap.ext
  intro x
  exact Subtype.ext (congrArg (fun g : Simplex X n ↦ g x) h)

private theorem supported_iff {U : Set X} {n : ℕ} (c : Ch X n) :
    Supported U c ↔ c ∈ (concreteMapChain ℚ (mvInclUToX U) n).range := by
  change Supported U c ↔ c ∈ range (Finsupp.mapDomain (fun s : Simplex U n ↦ (mvInclUToX U).comp s))
  rw [Finsupp.mem_range_mapDomain_iff _ (inc_injective U n)]
  constructor
  · intro h s hs
    by_contra hne
    have hm : ∀ x, s x ∈ U := fun x ↦ h s (Finsupp.mem_support_iff.mpr hne) (mem_range_self _)
    exact hs ⟨⟨fun x ↦ ⟨s x, hm x⟩, s.continuous.subtype_mk _⟩, rfl⟩
  · intro h s hs
    have hs' : s ∈ range (fun t : Simplex U n ↦ (mvInclUToX U).comp t) :=
      by_contra fun hn ↦ (Finsupp.mem_support_iff.mp hs) (h s hn)
    obtain ⟨t, rfl⟩ := hs'
    rintro _ ⟨x, rfl⟩
    exact (t x).property

private theorem cycle_of_inc (U : Set X) {n : ℕ} (c : Ch U n)
    (hc : Cycle (concreteMapChain ℚ (mvInclUToX U) n c)) : Cycle c := by
  cases n with
  | zero =>
    have he : (aug X).comp (concreteMapChain ℚ (mvInclUToX U) 0) = aug U :=
      Finsupp.lhom_ext fun s r ↦ by simp
    exact (LinearMap.congr_fun he c).symm.trans hc
  | succ n =>
    have hi : Function.Injective (concreteMapChain ℚ (mvInclUToX U) n) :=
      Finsupp.mapDomain_injective (inc_injective U n)
    apply hi
    rw [map_zero]
    exact (LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ (mvInclUToX U) n) c).symm.trans hc

/-- A null-homotopic inclusion gives linear fillings in the larger set for
augmented cycles supported in the smaller one. -/
theorem local_fill {U V : Set X} (h : V ⊆ U)
    (hh : (⟨Set.inclusion h, continuous_inclusion h⟩ : C(↥V, ↥U)).Nullhomotopic) (n : ℕ) :
    ∃ L : Ch X n →ₗ[ℚ] Ch X (n + 1), ∀ c, Supported V c → Cycle c →
      bd X n (L c) = c ∧ Supported U (L c) := by
  let i := mvInclUToX U
  let j : C(↥V, ↥U) := ⟨Set.inclusion h, continuous_inclusion h⟩
  let m := concreteMapChain ℚ i (n + 1)
  obtain ⟨S, hS⟩ := lift_range ((bd X n).comp m)
  refine ⟨m.comp S, fun c hs hc ↦ ⟨hS c ?_, (supported_iff _).mpr ⟨S c, rfl⟩⟩⟩
  obtain ⟨v, rfl⟩ := (supported_iff c).mp hs
  obtain ⟨w, hw⟩ := null_fill j hh v (cycle_of_inc V v hc)
  refine ⟨w, ?_⟩
  calc
    bd X n (m w) = concreteMapChain ℚ i n (bd U n w) :=
      LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ i n) w
    _ = concreteMapChain ℚ i n (concreteMapChain ℚ j n v) := by rw [hw]
    _ = concreteMapChain ℚ (i.comp j) n v :=
      (LinearMap.congr_fun (concreteMapChain_comp ℚ i j n) v).symm
    _ = _ := rfl

end TopologyByExample.Lefschetz
