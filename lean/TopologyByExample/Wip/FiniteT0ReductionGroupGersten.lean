/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.HNNExtension
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart03
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups
import Mathlib.Tactic.Group

/-!
# An HNN extension detecting noncommutativity

For the presentation of finite-space sample `5e1dffa9`, put `u = b⁻¹ a b`. Its relator
states that `u a u⁻¹ = a²`. In the Baumslag–Solitar group with generators `a` and `u`
and that relation, both generators have infinite order. The HNN extension identifying
the cyclic subgroups they generate therefore receives a homomorphism from the sample
presentation. The two generators in the Baumslag–Solitar subgroup witness noncommutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

open TopologyByExample.GroupTheory
open BaumslagSolitar12

/-- The relator of sample `5e1dffa9`, written `u⁻¹ a⁻² u a` for `u = b⁻¹ a b`. -/
def sample5e1dffa9 : Pres := ⟨2, [[3, 1, 2, 1, 1, 3, 0, 2, 0]]⟩

namespace BaumslagGersten

noncomputable section

private def zpowRangeEquiv {G : Type*} [Group G] (g : G)
    (h : Function.Injective (zpowersHom G g)) :
    Multiplicative ℤ ≃* (zpowersHom G g).range :=
  MulEquiv.ofBijective (zpowersHom G g).rangeRestrict
    ⟨fun _ _ e => h (congrArg Subtype.val e), (zpowersHom G g).rangeRestrict_surjective⟩

private def edgeEquiv :
    (zpowersHom BaumslagSolitar12 s).range ≃* (zpowersHom BaumslagSolitar12 b).range :=
  (zpowRangeEquiv s zpowers_s_injective).symm.trans (zpowRangeEquiv b zpowers_b_injective)

private abbrev Model :=
  HNNExtension BaumslagSolitar12 (zpowersHom BaumslagSolitar12 s).range
    (zpowersHom BaumslagSolitar12 b).range edgeEquiv

private def A : Model := HNNExtension.of b
private def U : Model := HNNExtension.of s
private def T : Model := HNNExtension.t

private theorem conjugates_U : T⁻¹ * A * T = U := by
  let S := zpowRangeEquiv s zpowers_s_injective
  have h := HNNExtension.equiv_eq_conj (φ := edgeEquiv) (S (Multiplicative.ofAdd 1))
  have hs : (↑(S (Multiplicative.ofAdd 1)) : BaumslagSolitar12) = s := by
    change s ^ (1 : ℤ) = s
    exact zpow_one s
  have hb : (↑(edgeEquiv (S (Multiplicative.ofAdd 1))) : BaumslagSolitar12) = b := by
    change (↑((zpowRangeEquiv b zpowers_b_injective) (S.symm (S (Multiplicative.ofAdd 1)))) :
      BaumslagSolitar12) = b
    rw [MulEquiv.symm_apply_apply]
    change b ^ (1 : ℤ) = b
    exact zpow_one b
  rw [hs, hb] at h
  change A = T * U * T⁻¹ at h
  rw [h]
  group

private theorem conjugates_A : U * A * U⁻¹ = A ^ 2 := by
  simpa only [A, U, map_mul, map_inv, map_pow] using
    congrArg (HNNExtension.of : BaumslagSolitar12 →* Model) s_mul_b_mul_inv_s

private def gen : Fin 2 → Model := ![A, T]

private theorem lift_rel :
    FreeGroup.lift gen (evalWord 2 [3, 1, 2, 1, 1, 3, 0, 2, 0]) = 1 := by
  have ha : letter 2 0 = FreeGroup.of (0 : Fin 2) := rfl
  have ht : letter 2 2 = FreeGroup.of (1 : Fin 2) := rfl
  have ha' : letter 2 1 = (FreeGroup.of (0 : Fin 2))⁻¹ := rfl
  have ht' : letter 2 3 = (FreeGroup.of (1 : Fin 2))⁻¹ := rfl
  simp only [evalWord_cons, evalWord_nil, map_mul, map_inv, map_one, ha, ht, ha', ht',
    FreeGroup.lift_apply_of, gen,
    Matrix.cons_val_zero, Matrix.cons_val_one]
  calc
    _ = (T⁻¹ * A * T)⁻¹ * (A ^ 2)⁻¹ * (T⁻¹ * A * T) * A := by group
    _ = 1 := by rw [conjugates_U, ← conjugates_A]; group

private def representation : sample5e1dffa9.Group →* Model :=
  PresentedGroup.toGroup (f := gen) (by
    rintro _ ⟨r, hr, rfl⟩
    change r ∈ [[3, 1, 2, 1, 1, 3, 0, 2, 0]] at hr
    rw [List.mem_singleton.mp hr]
    exact lift_rel)

private theorem rep_a : representation (sample5e1dffa9.elem [0]) = A := by
  rw [show sample5e1dffa9.elem [0] = PresentedGroup.of (0 : Fin 2) from
    sample5e1dffa9.elem_gen (show 0 < sample5e1dffa9.gens by decide)]
  exact PresentedGroup.toGroup.of _

private theorem rep_b : representation (sample5e1dffa9.elem [2]) = T := by
  rw [show sample5e1dffa9.elem [2] = PresentedGroup.of (1 : Fin 2) from
    sample5e1dffa9.elem_gen (show 1 < sample5e1dffa9.gens by decide)]
  exact PresentedGroup.toGroup.of _

/-- The element represented by the first generator has infinite order. -/
theorem not_isOfFinOrder_a : ¬ IsOfFinOrder (sample5e1dffa9.elem [0]) := by
  intro h
  obtain ⟨n, hn, hp⟩ := isOfFinOrder_iff_pow_eq_one.mp (representation.isOfFinOrder h)
  rw [rep_a] at hp
  have hpow := HNNExtension.of_injective edgeEquiv (show
    (HNNExtension.of : BaumslagSolitar12 →* Model) (b ^ n) = HNNExtension.of 1 by
    rw [map_pow, map_one, ← A]
    exact hp)
  have he := zpowers_b_injective (a₁ := Multiplicative.ofAdd (n : ℤ)) (a₂ := 1)
    (by change b ^ (n : ℤ) = b ^ (0 : ℤ); simpa only [zpow_natCast, zpow_zero] using hpow)
  have hn' : (n : ℤ) = 0 := congrArg Multiplicative.toAdd he
  exact (Nat.ne_of_gt hn) (by exact_mod_cast hn')

/-- The two generators of sample `5e1dffa9` do not commute. -/
theorem generators_not_commute :
    sample5e1dffa9.elem [0] * sample5e1dffa9.elem [2] ≠
      sample5e1dffa9.elem [2] * sample5e1dffa9.elem [0] := by
  intro h
  have hAT := congrArg representation h
  simp only [map_mul, rep_a, rep_b] at hAT
  have hAU : U = A := by
    rw [← conjugates_U, mul_assoc, hAT, ← mul_assoc, inv_mul_cancel, one_mul]
  have hs : (HNNExtension.of : BaumslagSolitar12 →* Model) s = HNNExtension.of b := hAU
  have hs' : s ^ (1 : ℤ) = b ^ (1 : ℤ) := by
    rw [zpow_one, zpow_one]
    exact HNNExtension.of_injective edgeEquiv hs
  have he := congrArg (fun x => model x 0) hs'
  change model (s ^ (1 : ℤ)) 0 = model (b ^ (1 : ℤ)) 0 at he
  rw [model_s_zpow_apply, model_b_zpow_apply] at he
  norm_num at he

end

end BaumslagGersten

end TopologyByExample.GroupCert.Examples
