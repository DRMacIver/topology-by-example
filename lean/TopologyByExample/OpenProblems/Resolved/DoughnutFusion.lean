/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Cardinal invariants of the completely doughnut null ideal

A subinterval avoiding a null set can keep finitely many prescribed coordinates
free, by treating both values of each coordinate in turn. Fusion then keeps
infinitely many coordinates free while avoiding a countable family. Under CH
this lower bound meets the upper bound from the cover by singletons.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DoughnutFusion

open PorterWoodsMonkSetTheory

private abbrev Pts := {X : Set ℕ // X.Infinite}

private def Avoids (Z : Set Pts) (a b : Set ℕ) : Prop :=
  ∀ X : Pts, a ⊆ X.val ∧ X.val ⊆ b → X ∉ Z

private def Null (Z : Set Pts) : Prop :=
  ∀ a b : Set ℕ, (b \ a).Infinite → a ⊆ b →
    ∃ c d : Set ℕ, a ⊆ c ∧ c ⊆ d ∧ d ⊆ b ∧ (d \ c).Infinite ∧ Avoids Z c d

private theorem keep {Z : Set Pts} (hz : Null Z) {s : Set ℕ} (hs : s.Finite)
    (a b : Set ℕ) (hi : (b \ a).Infinite) (hab : a ⊆ b) (hf : s ⊆ b \ a) :
    ∃ c d : Set ℕ, a ⊆ c ∧ c ⊆ d ∧ d ⊆ b ∧ (d \ c).Infinite ∧
      s ⊆ d \ c ∧ Avoids Z c d := by
  induction s, hs using Set.Finite.induction_on generalizing a b with
  | empty =>
    obtain ⟨c, d, hc, hcd, hd, hi', hz'⟩ := hz a b hi hab
    exact ⟨c, d, hc, hcd, hd, hi', empty_subset _, hz'⟩
  | @insert i s hn _ ih =>
    have hfi := hf (mem_insert _ _)
    have hfs : s ⊆ b \ a := (subset_insert i s).trans hf
    obtain ⟨c, d, hac, hcd, hdb, hi', hsc, hz₀⟩ :=
      ih a (b \ {i}) ((hi.sdiff (finite_singleton i)).mono (by grind))
        (by grind) (by grind)
    obtain ⟨u, v, hcu, huv, hvd, hi'', hsv, hz₁⟩ :=
      ih (insert i c) (insert i d) ((hi'.sdiff (finite_singleton i)).mono (by grind))
        (by grind) (by grind)
    refine ⟨u \ {i}, v, by grind, sdiff_subset.trans huv, by grind,
      hi''.mono (by grind), by grind, ?_⟩
    rintro X ⟨hx, hy⟩
    by_cases hm : i ∈ X.val
    · exact hz₁ X ⟨by grind, hy⟩
    · exact hz₀ X ⟨by grind, by grind⟩

private structure Stage where
  a : Set ℕ
  b : Set ℕ
  s : Set ℕ
  sub : a ⊆ b
  inf : (b \ a).Infinite
  fin : s.Finite
  free : s ⊆ b \ a

private theorem step (p : Stage) (n : ℕ) {Z : Set Pts} (hz : Null Z) :
    ∃ q : Stage, p.a ⊆ q.a ∧ q.b ⊆ p.b ∧ p.s ⊆ q.s ∧
      (∃ i ∈ q.s, n < i) ∧ Avoids Z q.a q.b := by
  obtain ⟨i, hi, hni⟩ := p.inf.exists_gt n
  obtain ⟨c, d, hc, hcd, hd, hin, hs, hz'⟩ :=
    keep hz (p.fin.insert i) p.a p.b p.inf p.sub (insert_subset hi p.free)
  exact ⟨⟨c, d, insert i p.s, hcd, hin, p.fin.insert _, hs⟩, hc, hd,
    subset_insert _ _, ⟨i, mem_insert _ _, hni⟩, hz'⟩

private theorem fusion (Z : ℕ → Set Pts) (hz : ∀ n, Null (Z n)) : Null (⋃ n, Z n) := by
  intro a b hi hab
  let p : ℕ → Stage := Nat.rec ⟨a, b, ∅, hab, hi, finite_empty, empty_subset _⟩
    (fun n q => (step q n (hz n)).choose)
  have hp (n : ℕ) : (p n).a ⊆ (p (n + 1)).a ∧ (p (n + 1)).b ⊆ (p n).b ∧
      (p n).s ⊆ (p (n + 1)).s ∧ (∃ i ∈ (p (n + 1)).s, n < i) ∧
      Avoids (Z n) (p (n + 1)).a (p (n + 1)).b := (step (p n) n (hz n)).choose_spec
  have ha : Monotone (fun n => (p n).a) := monotone_nat_of_le_succ (fun n => (hp n).1)
  have hb : Antitone (fun n => (p n).b) := antitone_nat_of_succ_le (fun n => (hp n).2.1)
  have hs : Monotone (fun n => (p n).s) := monotone_nat_of_le_succ (fun n => (hp n).2.2.1)
  let A := ⋃ n, (p n).a
  let B := ⋂ n, (p n).b
  have sub (n : ℕ) : (p n).a ⊆ A := subset_iUnion (fun m => (p m).a) n
  have sup (n : ℕ) : B ⊆ (p n).b := iInter_subset (fun m => (p m).b) n
  refine ⟨A, B, sub 0, iUnion_subset fun n => subset_iInter fun m => ?_, sup 0,
    infinite_of_forall_exists_gt ?_, ?_⟩
  · exact (ha (le_max_left n m)).trans
      ((p (max n m)).sub.trans (hb (le_max_right n m)))
  · intro n
    obtain ⟨i, hi', hgt⟩ := (hp n).2.2.2.1
    have hfree (m : ℕ) : i ∈ (p m).b \ (p m).a := by
      have hf := (p (max (n + 1) m)).free (hs (le_max_left _ _) hi')
      exact ⟨hb (le_max_right _ _) hf.1, fun h => hf.2 (ha (le_max_right _ _) h)⟩
    exact ⟨i, ⟨mem_iInter.mpr (fun m => (hfree m).1), fun h => by
      obtain ⟨m, hm⟩ := mem_iUnion.mp h
      exact (hfree m).2 hm⟩, hgt⟩
  · rintro X ⟨hx, hy⟩ hz'
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz'
    exact (hp n).2.2.2.2 X ⟨(sub (n + 1)).trans hx, hy.trans (sup (n + 1))⟩ hn

private theorem singleton (X : Pts) : Null {X} := by
  intro a b hi hab
  obtain ⟨i, hib, hia⟩ := hi.nonempty
  have hi' := hi.sdiff (finite_singleton i)
  by_cases hx : i ∈ X.val
  · refine ⟨a, b \ {i}, Subset.rfl, by grind, sdiff_subset, hi'.mono (by grind), ?_⟩
    rintro Y ⟨_, hY⟩ rfl
    exact (hY hx).2 rfl
  · refine ⟨insert i a, b, subset_insert _ _, insert_subset hib hab, Subset.rfl,
      hi'.mono (by grind), ?_⟩
    rintro Y ⟨hY, _⟩ rfl
    exact hx (hY (mem_insert _ _))

private theorem full : ¬ Null univ := by
  intro h
  obtain ⟨a, b, _, hab, _, hi, hn⟩ :=
    h ∅ univ (by simpa using (infinite_univ (α := ℕ))) (empty_subset _)
  exact hn ⟨b, hi.mono sdiff_subset⟩ ⟨hab, Subset.rfl⟩ (mem_univ _)

private theorem countable {S : Set (Set Pts)} (hs : #S ≤ ℵ₀)
    (hn : ∀ Z ∈ S, Null Z) : Null (⋃₀ S) := by
  rcases S.eq_empty_or_nonempty with rfl | h
  · rw [sUnion_empty]
    exact fun a b hi hab => ⟨a, b, Subset.rfl, hab, Subset.rfl, hi, fun _ _ => notMem_empty _⟩
  obtain ⟨Z, rfl⟩ := (le_aleph0_iff_set_countable.mp hs).exists_eq_range h
  rw [sUnion_range]
  exact fusion Z (fun n => hn _ ⟨n, rfl⟩)

private def ad : Set Cardinal.{0} :=
  {κ | ∃ S : Set (Set Pts), (∀ Z ∈ S, Null Z) ∧ ¬ Null (⋃₀ S) ∧ #S = κ}

private def cov : Set Cardinal.{0} :=
  {κ | ∃ S : Set (Set Pts), (∀ Z ∈ S, Null Z) ∧ ⋃₀ S = Set.univ ∧ #S = κ}

private def uni : Set Cardinal.{0} :=
  {κ | ∃ Z : Set Pts, ¬ Null Z ∧ #Z = κ}

private theorem cover (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : ∃ κ ∈ cov, κ ≤ ℵ₁ := by
  let S := range (fun X : Pts => ({X} : Set Pts))
  refine ⟨#S, ⟨S, ?_, ?_, rfl⟩, mk_range_le.trans ((mk_subtype_le _).trans ?_)⟩
  · rintro _ ⟨X, rfl⟩
    exact singleton X
  · ext X
    exact iff_of_true (mem_sUnion.mpr ⟨_, ⟨X, rfl⟩, rfl⟩) (mem_univ _)
  · rw [mk_set, mk_nat, two_power_aleph0, hc]

private theorem add_le_cov : cov ⊆ ad := by
  rintro _ ⟨S, hn, he, rfl⟩
  exact ⟨S, hn, by rw [he]; exact full, rfl⟩

private theorem add_bound (hc : (𝔠 : Cardinal.{0}) = ℵ₁) : sInf ad = ℵ₁ := by
  obtain ⟨κ, hκ, hle⟩ := cover hc
  refine le_antisymm ((csInf_le' (add_le_cov hκ)).trans hle)
    (le_csInf ⟨κ, add_le_cov hκ⟩ ?_)
  rintro _ ⟨S, hn, hs, rfl⟩
  exact aleph_one_le_iff.mpr (lt_of_not_ge (fun he => hs (countable he hn)))

/-- Under CH, the additivity number is ℵ₁ (TBE-OP-2242). -/
public theorem additivity (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    DoughnutNullAdditivityEqualsAlephOne := add_bound hc

/-- Under CH, the singleton cover attains the additivity bound (TBE-OP-1831). -/
public theorem equality (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    DoughnutNullAdditivityEqualsCovering := by
  change sInf ad = sInf cov
  obtain ⟨κ, hk, hle⟩ := cover hc
  exact le_antisymm (le_csInf ⟨κ, hk⟩ fun _ h => csInf_le' (add_le_cov h))
    (((csInf_le' hk).trans hle).trans_eq (add_bound hc).symm)

/-- Under CH, every non-null set has size at least the covering number (TBE-OP-3844). -/
public theorem uniformity (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    DoughnutNullCoveringLeUniformity := by
  change sInf cov ≤ sInf uni
  obtain ⟨κ, hk, hle⟩ := cover hc
  refine ((csInf_le' hk).trans hle).trans (le_csInf ⟨_, univ, full, rfl⟩ ?_)
  rintro _ ⟨Z, hn, rfl⟩
  apply aleph_one_le_iff.mpr
  refine lt_of_not_ge fun he => hn ?_
  have hz := countable (S := range (fun X : Z => ({X.val} : Set Pts)))
    (mk_range_le.trans he) (by rintro _ ⟨X, rfl⟩; exact singleton _)
  have eq : ⋃₀ range (fun X : Z => ({X.val} : Set Pts)) = Z := by
    ext X
    simp
  rwa [eq] at hz

end TopologyByExample.OpenProblems.Resolved.DoughnutFusion
