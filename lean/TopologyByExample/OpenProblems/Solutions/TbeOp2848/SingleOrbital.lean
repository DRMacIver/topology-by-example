/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import Mathlib.Topology.Algebra.Order.ArchimedeanDiscrete

/-!
# Conjugacy on a single orbital

Integer iterates of a half-open fundamental interval give coordinates in which the action
becomes translation. The resulting bijection preserves order even at the interval endpoints.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2848

private theorem continuous_subgroup_orderIso (G : AddSubgroup ℝ) (e : G ≃o G) :
    Continuous e := by
  rcases G.dense_or_isCyclic with hd | hc
  · have : OrderTopology G :=
      induced_orderTopology ((↑) : G → ℝ) Iff.rfl fun {x y} hxy => by
        obtain ⟨a, hag, ha⟩ := hd.exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr hxy)
        exact ⟨⟨a, hag⟩, ha⟩
    exact e.continuous
  · have := AddSubgroup.isAddCyclic_iff_discreteTopology.mp hc
    exact continuous_of_discreteTopology

private theorem strictMono_symm {G : AddSubgroup ℝ} {f : G ≃ₜ G} (hm : StrictMono f) :
    StrictMono f.symm := by
  intro x y h
  apply hm.lt_iff_lt.mp
  simpa using h

private theorem strictMono_powers {G : AddSubgroup ℝ} {f : G ≃ₜ G} (hm : StrictMono f)
    (n : ℤ) : StrictMono ⇑(f ^ n) := by
  have hn (h : G ≃ₜ G) (hh : StrictMono h) (k : ℕ) : StrictMono ⇑(h ^ k) := by
    induction k with
    | zero =>
      intro x y hxy
      simpa using hxy
    | succ k ih =>
      intro x y hxy
      simpa only [pow_succ, Homeomorph.mul_apply] using ih (hh hxy)
  cases n with
  | ofNat k => simpa using hn f hm k
  | negSucc k => simpa [zpow_negSucc, ← inv_pow] using hn f⁻¹ (strictMono_symm hm) (k + 1)

private theorem conjugate_of_positive (G : AddSubgroup ℝ) (f : G ≃ₜ G) (hm : StrictMono f)
    (ha : 0 < f 0)
    (hall : ∀ y : G, ∃ m n : ℤ, (f ^ m) 0 ≤ y ∧ y ≤ (f ^ n) 0) :
    ∃ (t : G ≃ₜ G) (a : G), ∀ x, t (f x) = t x + a := by
  classical
  let a := f 0
  let I := Ico (0 : G) a
  let F (p : ℤ × I) : G := (f ^ p.1) p.2.val
  let T (p : ℤ × I) : G := p.1 • a + p.2.val
  have ho : StrictMono (fun n : ℤ => (f ^ n) 0) := by
    refine strictMono_int_of_lt_succ fun n => ?_
    simpa only [zpow_add_one, Homeomorph.mul_apply] using strictMono_powers hm n ha
  have hF (p : ℤ × I) : (f ^ p.1) 0 ≤ F p ∧ F p < (f ^ (p.1 + 1)) 0 := by
    exact ⟨(strictMono_powers hm p.1).monotone p.2.property.1,
      by simpa only [zpow_add_one, Homeomorph.mul_apply] using
           strictMono_powers hm p.1 p.2.property.2⟩
  have hT (p : ℤ × I) : p.1 • a ≤ T p ∧ T p < (p.1 + 1) • a := by
    refine ⟨le_add_of_nonneg_right p.2.property.1, ?_⟩
    simpa only [T, add_zsmul, one_zsmul] using
      add_lt_add_right p.2.property.2 (p.1 • a)
  have hsep {p q : ℤ × I} (hlt : p.1 < q.1) : F p < F q ∧ T p < T q := by
    have hij : p.1 + 1 ≤ q.1 := by omega
    exact ⟨(hF p).2.trans_le ((ho.monotone hij).trans (hF q).1),
      (hT p).2.trans_le ((zsmul_le_zsmul_left ha.le hij).trans (hT q).1)⟩
  have order (p q : ℤ × I) : F p < F q ↔ T p < T q := by
    rcases lt_trichotomy p.1 q.1 with h | h | h
    · exact iff_of_true (hsep h).1 (hsep h).2
    · simp only [F, T, h, (strictMono_powers hm q.1).lt_iff_lt, add_lt_add_iff_left]
    · exact iff_of_false (hsep h).1.not_gt (hsep h).2.not_gt
  have hinjF : Function.Injective F := by
    intro p q he
    have hp : p.1 = q.1 := by
      rcases lt_trichotomy p.1 q.1 with h | h | h
      · exact False.elim ((hsep h).1.ne he)
      · exact h
      · exact False.elim ((hsep h).1.ne he.symm)
    apply Prod.ext hp
    apply Subtype.ext
    exact (f ^ q.1).injective (by simpa only [F, hp] using he)
  have hsurF : Function.Surjective F := by
    intro y
    obtain ⟨l, u, hl, hu⟩ := hall y
    obtain ⟨n, hn, hmax⟩ := Int.exists_greatest_of_bdd
      (P := fun n : ℤ => (f ^ n) 0 ≤ y)
      ⟨u, fun z hz => ho.le_iff_le.mp (hz.trans hu)⟩ ⟨l, hl⟩
    have hn' : y < (f ^ (n + 1)) 0 := lt_of_not_ge fun h => by
      have := hmax (n + 1) h
      omega
    let b := (f ^ n).symm y
    have hb : b ∈ I := by
      refine ⟨(strictMono_powers hm n).le_iff_le.mp (by simpa [b] using hn), ?_⟩
      apply (strictMono_powers hm n).lt_iff_lt.mp
      simpa only [b, a, zpow_add_one, Homeomorph.mul_apply, Homeomorph.apply_symm_apply] using hn'
    exact ⟨(n, ⟨b, hb⟩), (f ^ n).apply_symm_apply _⟩
  have hsurT : Function.Surjective T := by
    intro y
    have : Archimedean G := Archimedean.comap G.subtype (fun _ _ h ↦ h)
    obtain ⟨n, hn, -⟩ := existsUnique_sub_zsmul_mem_Ico ha y 0
    refine ⟨(n, ⟨y - n • a, by simpa [I, a] using hn⟩), ?_⟩
    simp [T]
  let e := Equiv.ofBijective F ⟨hinjF, hsurF⟩
  let t (x : G) := T (e.symm x)
  have ht (p : ℤ × I) : t (F p) = T p := by
    change T (e.symm (e p)) = _
    simp
  have hmono : StrictMono t := by
    intro x y hxy
    obtain ⟨p, rfl⟩ := hsurF x
    obtain ⟨q, rfl⟩ := hsurF y
    simpa only [ht] using (order p q).mp hxy
  have hsur : Function.Surjective t := fun y => by
    obtain ⟨p, rfl⟩ := hsurT y
    exact ⟨F p, ht p⟩
  let o : G ≃o G := ⟨Equiv.ofBijective t ⟨hmono.injective, hsur⟩, hmono.le_iff_le⟩
  let H : G ≃ₜ G := ⟨o.toEquiv, continuous_subgroup_orderIso G o,
    continuous_subgroup_orderIso G o.symm⟩
  refine ⟨H, a, fun x => ?_⟩
  obtain ⟨p, rfl⟩ := hsurF x
  have hstep : f (F p) = F (p.1 + 1, p.2) := by
    change f ((f ^ p.1) _) = (f ^ (p.1 + 1)) _
    rw [add_comm p.1, zpow_add, zpow_one, Homeomorph.mul_apply]
  change t (f (F p)) = t (F p) + a
  rw [hstep, ht, ht]
  simp [T, add_zsmul, add_right_comm]

/-- If the iterates of zero bracket every subgroup element, the given action is conjugate
to a translation of the subgroup. -/
theorem conjugate_of_single_orbital (G : AddSubgroup ℝ) (f : G ≃ₜ G) (hm : StrictMono f)
    (hfree : ∀ x, f x ≠ x)
    (hall : ∀ y : G, ∃ m n : ℤ, (f ^ m) 0 ≤ y ∧ y ≤ (f ^ n) 0) :
    ∃ (t : G ≃ₜ G) (a : G), ∀ x, t (f x) = t x + a := by
  rcases lt_or_gt_of_ne (hfree 0) with h | h
  · have h' : 0 < f.symm 0 := hm.lt_iff_lt.mp (by simpa using h)
    have hall' (y : G) : ∃ m n : ℤ, (f⁻¹ ^ m) 0 ≤ y ∧ y ≤ (f⁻¹ ^ n) 0 := by
      obtain ⟨m, n, hm', hn'⟩ := hall y
      exact ⟨-m, -n, by simpa using hm', by simpa using hn'⟩
    obtain ⟨t, a, ht⟩ := conjugate_of_positive G f⁻¹ (strictMono_symm hm) h' hall'
    refine ⟨t, -a, fun x => ?_⟩
    have hx := ht (f x)
    simp only [Homeomorph.inv_apply, Homeomorph.symm_apply_apply] at hx
    rw [hx]
    abel
  · exact conjugate_of_positive G f hm h hall

end TopologyByExample.OpenProblems.Solutions.TbeOp2848
