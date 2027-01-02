/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HSpaceHopfFinite
import all TopologyByExample.Theorems.HSpaceHopfFinite
import all TopologyByExample.Theorems.HSpaceCaps

/-!
# Positive homology of H-spaces with multiplicity-two refinements

Over a field, the reduced homology is at most one-dimensional. The first
positive class gives a degree-lowering operator whose graded commutator
with multiplication by that class is the identity. A single positive cap
already has image in the line spanned by the unit. The commutator then
makes the lowering operator injective on positive homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

universe u

variable {X : Type u} [TopologicalSpace X]

section Caps

variable [Coefficients] (s : Split X)

private theorem aug_lower {x} (hp : s.P x = x) (u : V (SX X) →ₗ[𝕜] 𝕜) :
    aug (sing X).g (s.lower u x) = u x := by
  have h (w : V (SX X × SX X)) :
      aug (sing X).g (cap u w) = u (capR (aug (sing X).g) w) := by
    induction w using lin with
    | zero => simp only [map_zero]
    | add _ _ h k => simp only [map_add, h, k]
    | smul _ _ h => simp only [map_smul, h]
    | basis p =>
      obtain ⟨i, j⟩ := p
      rw [← tens_e, cap_tens, capR_tens, map_smul, map_smul, smul_eq_mul, smul_eq_mul,
        mul_comm]
  exact (h (s.com.app x)).trans (congrArg u (s.first_com hp))

variable [HSpace X]

private theorem capLevel_one {x} (h : x ∈ s.capLevel 1) :
    x = aug (sing X).g x • s.U := by
  obtain ⟨hp, hh⟩ := (s.mem_capLevel_succ).mp h
  ext i
  have he : s.lower (s.dual i) x = 0 :=
    (Submodule.mem_bot 𝕜).mp (hh _ (s.dual_unit i)).1
  have hd := s.aug_lower hp (s.dual i)
  rw [he, map_zero, dual, LinearMap.sub_apply, Finsupp.lapply_apply, LinearMap.smul_apply,
    smul_eq_mul, eq_comm, sub_eq_zero] at hd
  rw [Finsupp.smul_apply, smul_eq_mul, hd, mul_comm]

variable [PathConnectedSpace X] (hs : LocalHomotopy.SemiContractible X)
  (hb : BoundedSupports X 1)

include hs hb in
private theorem lower_unit {x} (hp : s.P x = x) {u : V (SX X) →ₗ[𝕜] 𝕜} (hu : u s.U = 0) :
    s.lower u x = u x • s.U := by
  have hc (y) : s.P y ∈ s.capLevel 2 := by
    induction y using lin with
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add _ _ h k => rw [map_add]; exact Submodule.add_mem _ h k
    | smul r _ h => rw [map_smul]; exact Submodule.smul_mem _ r h
    | basis i =>
      obtain ⟨n, t⟩ := i
      rw [← incl_e, s.P_incl]
      exact s.homogeneous hs hb _
  have hx : x ∈ s.capLevel 2 := hp ▸ hc x
  have he : s.lower u x ∈ s.capLevel 1 := ((s.mem_capLevel_succ.mp hx).2 _ hu).1
  exact (s.capLevel_one he).trans (by rw [s.aug_lower hp])

include s hs hb in
private theorem positive_injective (h : ∃ n, 0 < n ∧ ¬Subsingleton (SingularHomology 𝕜 X n)) :
    ∃ m : ℕ, 0 < m ∧ ∀ n : ℕ, 0 < n →
      (∃ f : SingularHomology 𝕜 X n →ₗ[𝕜] 𝕜, Function.Injective f) ∧
      (n ≠ m → Subsingleton (SingularHomology 𝕜 X n)) := by
  obtain ⟨m, hm, hl, z, hz, hp, u, huz, hu⟩ := s.detect h
  have hU := hu 0 hm.ne _ s.U_mem
  refine ⟨m, hm, fun n hn ↦ ?_⟩
  let f := u.comp ((incl X n).comp (s.i n))
  have inj : Function.Injective f := by
    apply (injective_iff_map_eq_zero _).mpr
    intro v hv
    let x := incl X n (s.i n v)
    have hx : s.P x = x := by dsimp only [x]; rw [s.P_incl, s.pi]
    have hux : u x = 0 := hv
    have hur := hu (m + n) (by omega) _ (s.raise_mem hz (incl_mem X n (s.i n v)))
    have he := s.commutator hm hl hz hp huz hu x hx
    rw [s.lower_unit hs hb (s.raise_fixed _ _) hU, s.lower_unit hs hb hx hU, hux, hur,
      zero_smul, map_zero, smul_zero, add_zero] at he
    have he' := congrArg (fun y ↦ s.p n (proj X n y)) he
    dsimp only [x] at he'
    rw [map_zero, map_zero, proj_incl, s.pi] at he'
    exact he'.symm
  refine ⟨⟨f, inj⟩, fun hnm ↦ ⟨fun a b ↦ inj ?_⟩⟩
  exact (hu n hnm _ (incl_mem X n (s.i n a))).trans (hu n hnm _ (incl_mem X n (s.i n b))).symm

end Caps

/-- In each field, if positive homology occurs, it occurs in a single degree
and embeds linearly in the coefficient field. -/
theorem one_degree [PathPreconnectedSpace X] [hX : AdmitsHSpaceStructure X]
    (hs : LocalHomotopy.SemiContractible X) (hb : BoundedSupports X 1) (K : Type) [Field K]
    {j : ℕ} (hj : 0 < j) (h : ¬Subsingleton (SingularHomology K X j)) :
    (∃ f : SingularHomology K X j →ₗ[K] K, Function.Injective f) ∧
    ∀ n : ℕ, 0 < n → n ≠ j → Subsingleton (SingularHomology K X n) := by
  let : Coefficients := ⟨K, inferInstance⟩
  obtain ⟨hX⟩ := hX.out
  let : HSpace X := hX
  have : Nonempty X := ⟨HSpace.e⟩
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨s⟩ := exists_split X
  obtain ⟨m, _, hm⟩ := s.positive_injective hs hb ⟨j, hj, h⟩
  have hjm : j = m := Classical.byContradiction fun he ↦ h ((hm j hj).2 he)
  subst m
  exact ⟨(hm j hj).1, fun n hn ↦ (hm n hn).2⟩

end TopologyByExample.CWComplexes.Hopf.Split
