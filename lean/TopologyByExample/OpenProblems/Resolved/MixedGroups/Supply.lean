/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Example

/-!
# Families with distinct multiples

Every eligible multiple of a labelled family is injective. Thus fewer
than continuum labels are ruled out by a subgroup of smaller cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {G : Type} [AddCommGroup G]

theorem Regular.ne_one {m : ℕ} {s : ℕ → G} (h : Regular m s) : m ≠ 1 := by
  rintro rfl
  have hk (n) : s n = 0 := by simpa using h.kill n
  exact Nat.zero_ne_one (h.inj ((hk 0).trans (hk 1).symm))

theorem supply_of_family {I : Type} {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) (hI : κ ≤ #I)
    {m : ℕ} (hm : m ≠ 1) (f : I → G)
    (hk : ∀ i, m • f i = 0)
    (hi : ∀ q : ℤ, ¬ (m : ℤ) ∣ q → Injective (fun i ↦ q • f i)) :
    Supply G κ m := by
  intro H hH
  let Q := {q : ℤ // ¬ (m : ℤ) ∣ q}
  let S (q : Q) := {i | q.val • f i ∈ H}
  have hs (q : Q) : #(S q) ≤ #H := by
    let F (x : S q) : H := ⟨q.val • f x.val, x.property⟩
    apply mk_le_of_injective (f := F)
    intro x y he
    exact Subtype.ext (hi _ q.property (congrArg Subtype.val he))
  have hsmall : #(⋃ q, S q) < #I := by
    apply lt_of_lt_of_le _ hI
    apply (mk_iUnion_le _).trans_lt
    exact Cardinal.mul_lt_of_lt hκ.le
      ((mk_subtype_le _).trans_lt (mk_int.trans_lt hκ)) ((ciSup_le' hs).trans_lt hH)
  obtain ⟨i, hi⟩ := (Set.ne_univ_iff_exists_notMem (⋃ q, S q)).mp
    (fun he ↦ hsmall.ne (by rw [he, mk_univ]))
  have hfree (q : ℤ) (hq : q • f i ∈ H) : (m : ℤ) ∣ q := by_contra fun h ↦
    hi (mem_iUnion.mpr ⟨⟨q, h⟩, hq⟩)
  refine ⟨f i, ?_, hk i, hfree⟩
  intro h
  have hd := Int.natCast_dvd_natCast.mp
    (show (m : ℤ) ∣ ((1 : ℕ) : ℤ) from hfree 1 (by simpa using h))
  exact hm (Nat.eq_one_of_dvd_one hd)

namespace Example

open Wallace

theorem supply {m : ℕ} (hm : m ≠ 1) : Supply V 𝔠 m := by
  cases m with
  | zero =>
    refine supply_of_family aleph0_lt_continuum mk_real.ge hm
      (fun r ↦ ((r, 0), 0)) (fun r ↦ zero_smul _ _) ?_
    intro q hq r s h
    have hn : q ≠ 0 := by simpa using hq
    have he : q • r = q • s := congrArg (fun z : V ↦ z.1.1) h
    exact ((AddCommute.all r s).zsmul_right_inj hn).mp he
  | succ n =>
    refine supply_of_family aleph0_lt_continuum mk_real.ge hm
      (fun r ↦ (0, generator n r))
      (fun r ↦ Prod.ext (smul_zero (n + 1) : (n + 1) • (0 : D) = 0)
        (kill_generator n r)) ?_
    intro q hq r s h
    by_contra hne
    have he := congrArg (fun z : V ↦ z.2.val (n, r)) h
    change (q • Finsupp.single (n, r) (point (n + 1))) (n, r) =
      (q • Finsupp.single (n, s) (point (n + 1))) (n, r) at he
    rw [Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne (by simpa using hne), smul_zero] at he
    apply hq
    rw [← order_point (show 0 < n + 1 by omega), addOrderOf_dvd_iff_zsmul_eq_zero]
    exact he


theorem card : #V ≤ 𝔠 := by
  have hc : #(ℕ →₀ T) ≤ ℵ₀ := mk_le_aleph0
  have hD : #D ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_real]
    exact (mul_le_mul' le_rfl (hc.trans aleph0_le_continuum)).trans_eq
      (mul_eq_self aleph0_le_continuum)
  have hR : #R ≤ 𝔠 := by
    refine (mk_le_of_injective reduced.subtype_injective).trans ?_
    rw [mk_finsupp_of_infinite, mk_prod, lift_id, lift_id, mk_nat, mk_real,
      aleph0_mul_eq aleph0_le_continuum]
    exact max_le le_rfl ((mk_le_aleph0).trans aleph0_le_continuum)
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' hD hR).trans_eq (mul_eq_self aleph0_le_continuum)

theorem has_topology : HasMainGroupTopology V := by
  apply of_supply aleph0_lt_continuum _ (Cardinal.cantor _).le
  · exact fun m s hs ↦ supply hs.ne_one
  · apply (mk_subtype_le _).trans
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right card).trans_eq continuum_power_aleph0


end Example

end TopologyByExample.OpenProblems.Resolved.MixedGroups
