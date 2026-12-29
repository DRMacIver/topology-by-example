/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04
import all TopologyByExample.OpenProblems.Resolved.BooleanPuncturedSubgroups
import Mathlib.Combinatorics.Hindman

/-!
# A joint continuity point in the Stone–Čech compactification of a countable group

Take the product of the countable Boolean group with the integers. Keep two countable
families of sets, one consisting of subgroups of the first factor and one of sets in the
product. Every member of the second family is invariant by some member of the first.
At each step use an idempotent `u` on the punctured subgroups and replace an ultrafilter
`v` on the second family by `u * v * u`. This absorbs `u` on both sides, allowing us to
alternate choices of representatives and subgroup generators so that a prescribed colour
is constant on every chosen coset. Under CH we can do this for every two-colouring.
The resulting rectangles establish continuity on the full product of compactifications.

This file adapts the Boolean subgroup arguments written by Codex (OpenAI's AI model) working
under the direction of Deklan Webster. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

open Set Filter Cardinal Function Topology
open TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8B
open TopologyByExample.OpenProblems.Resolved.BooleanPuncturedSubgroups

namespace TopologyByExample.OpenProblems.Resolved.JointContinuity

attribute [local instance] Ultrafilter.mul Ultrafilter.semigroup

private abbrev B := MalykhinG
private abbrev X := B × Multiplicative ℤ

private instance : Countable (Multiplicative ℤ) := (inferInstance : Countable ℤ)

private def emb (a : B) : X := (a, 1)

private theorem emb_mul (a b : B) : emb (a * b) = emb a * emb b := by
  simp [emb]

private theorem emb_one : emb 1 = 1 := rfl

/-- The same idempotent on the first factor of the larger group. -/
private theorem lifted_idem (u : Ultrafilter B) (hu : u * u = u) :
    u.map emb * u.map emb = u.map emb := by
  apply Ultrafilter.coe_inj.mp
  refine Filter.ext' fun p ↦ ?_
  change (∀ᶠ x in u, ∀ᶠ y in u, p (emb x * emb y)) ↔ ∀ᶠ x in u, p (emb x)
  simp only [← emb_mul]
  rw [← Ultrafilter.eventually_mul u u (fun x ↦ p (emb x)), hu]

private theorem sandwich (u : Ultrafilter B) (hu : u * u = u) (v : Ultrafilter X)
    (P : Set (Set X)) (hv : P ⊆ v.sets)
    (hp : ∀ C ∈ P, ∀ᶠ b in u, ∀ x ∈ C, x * emb b ∈ C) :
    ∃ w : Ultrafilter X, P ⊆ w.sets ∧ u.map emb * w = w ∧ w * u.map emb = w := by
  let q := u.map emb
  have hq : q * q = q := lifted_idem u hu
  refine ⟨q * v * q, ?_, ?_, ?_⟩
  · intro C hc
    change ∀ᶠ a in u, ∀ᶠ x in v, ∀ᶠ b in u, emb a * x * emb b ∈ C
    filter_upwards [hp C hc] with a ha
    filter_upwards [show C ∈ v from hv hc] with x hx
    filter_upwards [hp C hc] with b hb
    apply hb
    rw [mul_comm]
    exact ha x hx
  · rw [← mul_assoc, ← mul_assoc, hq]
  · rw [mul_assoc, hq]

/-- A finite subgroup of directions and finitely many chosen representatives. -/
private structure Good (u : Ultrafilter B) (w : Ultrafilter X) (A : Set X)
    (H : Set B) (T : Set X) : Prop where
  finite : H.Finite
  reps : T.Finite
  one : 1 ∈ H
  mul : ∀ a ∈ H, ∀ b ∈ H, a * b ∈ H
  future : ∀ b ∈ H, ∀ᶠ x in w, x * emb b ∈ A
  past : ∀ x ∈ T, ∀ b ∈ H, x * emb b ∈ A ∧ ∀ᶠ z in u, x * emb b * emb z ∈ A

private theorem Good.addRep {u : Ultrafilter B} {w : Ultrafilter X} {A : Set X}
    {H : Set B} {T : Set X} (h : Good u w A H T) (hw : w * u.map emb = w)
    {C : Set X} (hc : C ∈ w) :
    ∃ x ∈ C, Good u w A H (insert x T) := by
  have huge : ∀ᶠ x in w, ∀ b ∈ H, x * emb b ∈ A ∧ ∀ᶠ z in u, x * emb b * emb z ∈ A := by
    refine h.finite.eventually_all.mpr fun b hb ↦ (h.future b hb).and ?_
    have hh : ∀ᶠ x in w * u.map emb, x * emb b ∈ A := by rw [hw]; exact h.future b hb
    change ∀ᶠ x in w, ∀ᶠ z in u, x * emb z * emb b ∈ A at hh
    simpa only [mul_right_comm _ (emb b)] using hh
  obtain ⟨x, hx, hgood⟩ := (Filter.Eventually.and hc huge).exists
  refine ⟨x, hx, ⟨h.finite, h.reps.insert _, h.one, h.mul, h.future, ?_⟩⟩
  rintro _ (rfl | hy)
  · exact hgood
  · exact h.past _ hy

/-- Double the subgroup, retaining all previously chosen representatives. -/
private theorem Good.addDir {u : Ultrafilter B} {w : Ultrafilter X} {A : Set X}
    {H : Set B} {T : Set X} (h : Good u w A H T) (hu : u * u = u)
    (hw : u.map emb * w = w) {D : Set B} (hd : D ∈ u)
    (hf : (u : Filter B) ≤ cofinite) :
    ∃ K : Set B, Good u w A K T ∧ H ⊆ K ∧ ∃ z ∈ D, z ∈ K ∧ z ∉ H := by
  have future : ∀ᶠ z in u, ∀ b ∈ H, ∀ᶠ x in w, x * emb (b * z) ∈ A := by
    refine h.finite.eventually_all.mpr fun b hb ↦ ?_
    have hh : ∀ᶠ x in u.map emb * w, x * emb b ∈ A := by rw [hw]; exact h.future b hb
    change ∀ᶠ z in u, ∀ᶠ x in w, emb z * x * emb b ∈ A at hh
    filter_upwards [hh] with z hz
    filter_upwards [hz] with x hx
    rwa [emb_mul, ← mul_assoc, mul_right_comm, mul_comm x]
  have past : ∀ᶠ z in u, ∀ x ∈ T, ∀ b ∈ H,
      x * emb (b * z) ∈ A ∧ ∀ᶠ y in u, x * emb (b * z) * emb y ∈ A := by
    refine h.reps.eventually_all.mpr fun x hx ↦ h.finite.eventually_all.mpr fun b hb ↦ ?_
    have hr := (h.past x hx b hb).2
    have hs : ∀ᶠ a in u * u, x * emb b * emb a ∈ A := by rw [hu]; exact hr
    rw [Ultrafilter.eventually_mul] at hs
    simp only [emb_mul, ← mul_assoc] at hs ⊢
    exact hr.and hs
  have avoid : ∀ᶠ z in u, z ∉ H := hf h.finite.compl_mem_cofinite
  obtain ⟨z, ⟨hz, hout⟩, hz', hz''⟩ :=
    ((Filter.Eventually.and hd avoid).and (future.and past)).exists
  let K := H ∪ (fun x ↦ x * z) '' H
  refine ⟨K, ⟨h.finite.union (h.finite.image _), h.reps, Or.inl h.one, ?_, ?_, ?_⟩,
    subset_union_left, z, hz, Or.inr ⟨1, h.one, one_mul _⟩, hout⟩
  · rintro _ (hx | ⟨x, hx, rfl⟩) _ (hy | ⟨y, hy, rfl⟩)
    · exact Or.inl (h.mul _ hx _ hy)
    · exact Or.inr ⟨_, h.mul _ hx _ hy, mul_assoc _ _ _⟩
    · exact Or.inr ⟨_, h.mul _ hx _ hy, mul_right_comm _ _ _⟩
    · rw [mul_mul_mul_comm, malykhinG_mul_self, mul_one]
      exact Or.inl (h.mul _ hx _ hy)
  · rintro _ (hb | ⟨b, hb, rfl⟩)
    · exact h.future _ hb
    · exact hz' _ hb
  · rintro x hx _ (hb | ⟨b, hb, rfl⟩)
    · exact h.past _ hx _ hb
    · exact hz'' _ hx _ hb

private def cosets (A : Set X) (H : Subgroup B) : Set X :=
  {x | ∀ b ∈ H, x * emb b ∈ A}

/-- The subgroup simultaneously meets the old basic subgroups and has a coset in
the prescribed colour through a representative from each old test set. -/
private theorem buildCosets (u : Ultrafilter B) (w : Ultrafilter X) (hu : u * u = u)
    (hf : (u : Filter B) ≤ cofinite) (hl : u.map emb * w = w) (hr : w * u.map emb = w)
    (A : Set X) (ha : A ∈ w) (D : ℕ → Subgroup B) (hd : ∀ n, (D n : Set B) ∈ u)
    (C : ℕ → Set X) (hc : ∀ n, C n ∈ w) :
    ∃ H : Subgroup B, (∀ n, ∃ x ∈ C n, x ∈ cosets A H) ∧
      ∃ f : ℕ → B, Injective f ∧ ∀ n, f n ∈ H ∧ f n ∈ D n := by
  classical
  let State := {s : Set B × Set X // Good u w A s.1 s.2}
  have step (s : State) (n : ℕ) :
      ∃ t : State, s.val ≤ t.val ∧ (∃ x ∈ C n, x ∈ t.val.2) ∧
        ∃ z ∈ D n, z ∈ t.val.1 ∧ z ∉ s.val.1 := by
    obtain ⟨x, hx, hgood⟩ := s.property.addRep hr (hc n)
    obtain ⟨K, hk, hsub, hz⟩ := hgood.addDir hu hl (hd n) hf
    exact ⟨⟨(K, insert x s.val.2), hk⟩, ⟨hsub, subset_insert _ _⟩,
      ⟨x, hx, mem_insert _ _⟩, hz⟩
  have base : Good u w A {1} ∅ := by
    refine ⟨finite_singleton _, finite_empty, rfl, ?_, ?_, by simp⟩
    · simp
    · simpa only [mem_singleton_iff, forall_eq, emb_one, mul_one] using
        (show ∀ᶠ x in w, x ∈ A from ha)
  let s : ℕ → State := Nat.rec ⟨(_, _), base⟩ fun n t ↦ (step t n).choose
  have mono : Monotone (fun n ↦ (s n).val) :=
    monotone_nat_of_le_succ fun n ↦ (step (s n) n).choose_spec.1
  have next (n) : ∃ z ∈ D n, z ∈ (s (n + 1)).val.1 ∧ z ∉ (s n).val.1 :=
    (step (s n) n).choose_spec.2.2
  choose f hfD hmem hout using next
  let H : Subgroup B := {
    carrier := ⋃ n, (s n).val.1
    one_mem' := mem_iUnion.mpr ⟨0, (s 0).property.one⟩
    inv_mem' := fun h ↦ h
    mul_mem' := by
      intro x y hx hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact mem_iUnion.mpr ⟨max i j, (s _).property.mul _
        ((mono (le_max_left i j)).1 hi) _ ((mono (le_max_right i j)).1 hj)⟩ }
  refine ⟨H, ?_, f, ?_, fun n ↦ ⟨mem_iUnion.mpr ⟨n + 1, hmem n⟩, hfD n⟩⟩
  · intro n
    obtain ⟨x, hx, hmem⟩ := (step (s n) n).choose_spec.2.1
    change x ∈ (s (n + 1)).val.2 at hmem
    refine ⟨x, hx, fun b hb ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hb
    exact ((s (max (n + 1) i)).property.past x
      ((mono (le_max_left _ _)).2 hmem) b ((mono (le_max_right _ _)).1 hi)).1
  · have sep (i j : ℕ) (h : i < j) : f i ≠ f j :=
      fun e ↦ hout j (e ▸ (mono h).1 (hmem i))
    exact fun i j e ↦ le_antisymm (le_of_not_gt fun h ↦ sep _ _ h e.symm)
      (le_of_not_gt fun h ↦ sep _ _ h e)

private def high (n : ℤ) : Set X := {x | n ≤ x.2.toAdd}

private def punct (H : Subgroup B) : Set B := {x | x ∈ H ∧ x ≠ 1}

private abbrev Pair := Set (Subgroup B) × Set (Set X)

private structure Valid (s : Pair) : Prop where
  small : s.1.Countable
  adm : IsAdmissible s.1
  count : s.2.Countable
  tails : ∀ n, high n ∈ s.2
  compat : ∃ v : Ultrafilter X, s.2 ⊆ v.sets
  stable : ∀ C ∈ s.2, ∃ H ∈ s.1, ∀ b ∈ H, ∀ x ∈ C, x * emb b ∈ C

private abbrev Stage := {s : Pair // Valid s}

private theorem baseValid : Valid (range tailSubgroup, range high) := by
  obtain ⟨v, hv⟩ := exists_ultrafilter_le (atTop : Filter ℤ)
  refine ⟨countable_range _, malykhin_base_isAdmissible, countable_range _,
    fun n ↦ ⟨n, rfl⟩, ⟨v.map fun n ↦ (1, Multiplicative.ofAdd n), ?_⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact hv (eventually_ge_atTop n)
  · rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨0, rfl⟩, fun b _ x hx ↦ ?_⟩
    simpa [high, emb] using hx

/-- Closed conditions on ultrafilters persist through unions of increasing chains. -/
private theorem glue {Y I : Type} [LinearOrder I] [Nonempty I] (P : I → Set (Set Y))
    (hm : Monotone P) (hp : ∀ i, ∃ u : Ultrafilter Y, P i ⊆ u.sets) :
    ∃ u : Ultrafilter Y, ∀ i, P i ⊆ u.sets := by
  let E (i : I) := {u : Ultrafilter Y | P i ⊆ u.sets}
  have hc (i) : IsClosed (E i) := by
    have he : E i = ⋂ A ∈ P i, {u : Ultrafilter Y | A ∈ u} := by
      ext u
      simp only [E, mem_ofPred_eq, mem_iInter]
      exact ⟨fun h _ ha ↦ h ha, fun h _ ha ↦ h _ ha⟩
    exact he.symm ▸ isClosed_iInter fun A ↦ isClosed_iInter fun _ ↦ ultrafilter_isClosed_basic A
  have he : Antitone E := fun _ _ h _ hu ↦ (hm h).trans hu
  obtain ⟨u, hu⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed E
    he.directed_ge hp (fun i ↦ (hc i).isCompact) hc
  exact ⟨u, mem_iInter.mp hu⟩

private theorem directions (s : Stage) :
    ∃ (D : ℕ → Subgroup B) (u : Ultrafilter B), Antitone D ∧
      (∀ K ∈ finInterSubgroups s.val.1, ∃ n, D n ≤ K) ∧ u * u = u ∧
      (u : Filter B) ≤ cofinite ∧ (∀ n, punct (D n) ∈ u) ∧ punct '' s.val.1 ⊆ u.sets := by
  obtain ⟨D, hd, hm, hc⟩ :=
    exists_decreasing_subgroup_base s.property.small s.property.adm
  obtain ⟨u, hu, hub⟩ := get_idem D (fun i j h ↦ hm i j h)
    (fun i ↦ s.property.adm.2 _ (hd i)) (fun i ↦
      hc _ (mem_finInterSubgroups_self (s.property.adm.1 i)))
  have hf : (u : Filter B) ≤ cofinite := by
    rcases u.le_cofinite_or_eq_pure with h | ⟨x, rfl⟩
    · exact h
    exfalso
    have hx (n) : x ∈ D n ∧ x ≠ 1 := mem_pure.mp (hub n)
    obtain ⟨k, hk⟩ := Finset.ne_empty_iff_nonempty.mp
      (show x.s ≠ ∅ from fun e ↦ (hx 0).2 (malykhinG_ext e))
    obtain ⟨n, hn⟩ := hc _ (mem_finInterSubgroups_self (s.property.adm.1 (k + 1)))
    exact hn (hx n).1 k (Nat.lt_succ_self _) hk
  refine ⟨D, u, fun i j h ↦ hm i j h, hc, hu, hf, hub, ?_⟩
  rintro _ ⟨H, hh, rfl⟩
  obtain ⟨n, hn⟩ := hc _ (mem_finInterSubgroups_self hh)
  exact (hub n).mono fun _ h ↦ ⟨hn h.1, h.2⟩

private theorem insert_admissible (s : Stage) (D : ℕ → Subgroup B) (hm : Antitone D)
    (hc : ∀ K ∈ finInterSubgroups s.val.1, ∃ n, D n ≤ K)
    (H : Subgroup B) (f : ℕ → B) (hf : Injective f) (hmem : ∀ n, f n ∈ H ∧ f n ∈ D n) :
    IsAdmissible (insert H s.val.1) := by
  classical
  refine ⟨fun n ↦ Or.inr (s.property.adm.1 n), ?_⟩
  rintro _ ⟨F, hF, rfl⟩
  have sub : (↑(F.erase H) : Set _) ⊆ s.val.1 := by
    intro L hL
    obtain ⟨hne, h⟩ := Finset.mem_erase.mp hL
    exact (mem_insert_iff.mp (hF h)).resolve_left hne
  obtain ⟨n, hn⟩ := hc _ ⟨F.erase H, sub, rfl⟩
  have hinf : (range (fun m ↦ f (n + m))).Infinite :=
    infinite_range_of_injective fun _ _ h ↦ Nat.add_left_cancel (hf h)
  refine hinf.mono ?_
  rintro _ ⟨m, rfl⟩
  simp only [SetLike.mem_coe, Subgroup.mem_iInf]
  intro K hk
  by_cases he : K = H
  · exact he.symm ▸ (hmem _).1
  · have hh := hn (hm (Nat.le_add_right n m) (hmem _).2)
    exact Subgroup.mem_iInf.mp (Subgroup.mem_iInf.mp hh K) (Finset.mem_erase.mpr ⟨he, hk⟩)

private def Decides (s : Stage) (A : Set X) : Prop :=
  ∃ H ∈ s.val.1, ∃ C ∈ s.val.2, ∃ E : Set X, (E = A ∨ E = Aᶜ) ∧ C ⊆ cosets E H

/-- Extend both families, deciding a prescribed set by one rectangle. -/
private theorem extend (s : Stage) (A : Set X) :
    ∃ t : Stage, s.val ≤ t.val ∧ Decides t A := by
  classical
  obtain ⟨D, u, hm, hc, hu, hf, hd, hp⟩ := directions s
  obtain ⟨v, hv⟩ := s.property.compat
  obtain ⟨w, hw, hl, hr⟩ := sandwich u hu v _ hv (by
    intro C ha
    obtain ⟨H, hh, ht⟩ := s.property.stable C ha
    have hm : punct H ∈ u := hp ⟨H, hh, rfl⟩
    filter_upwards [hm] with b hb using ht b hb.1)
  obtain ⟨E, he, he'⟩ : ∃ E ∈ w, E = A ∨ E = Aᶜ := by
    rcases Ultrafilter.mem_or_compl_mem w A with h | h
    · exact ⟨A, h, Or.inl rfl⟩
    · exact ⟨Aᶜ, h, Or.inr rfl⟩
  have : Countable s.val.2 := s.property.count.to_subtype
  have : Nonempty s.val.2 := ⟨⟨_, s.property.tails 0⟩⟩
  obtain ⟨e, hen⟩ := exists_surjective_nat s.val.2
  let C (n : ℕ) : Set X := {x | ∀ i ≤ n, x ∈ (e i).val}
  have hC (n : ℕ) : C n ∈ w :=
    (finite_Iic n).eventually_all.mpr fun i _ ↦ hw (e i).property
  obtain ⟨H, hx, f, hfi, hmem⟩ := buildCosets u w hu hf hl hr E he D
    (fun n ↦ (show ∀ᶠ z in u, z ∈ punct (D n) from hd n).mono fun _ h ↦ h.1) C hC
  choose x ht hx' using hx
  obtain ⟨p, hpt⟩ := exists_ultrafilter_le (atTop : Filter ℕ)
  have hs : Valid (insert H s.val.1, insert (cosets E H) s.val.2) := by
    refine ⟨s.property.small.insert H, insert_admissible s D hm hc H f hfi hmem,
      s.property.count.insert _, fun n ↦ Or.inr (s.property.tails n), ⟨p.map x, ?_⟩, ?_⟩
    · rintro _ (rfl | h)
      · change ∀ᶠ n in p, x n ∈ cosets E H
        exact Eventually.of_forall hx'
      · obtain ⟨i, hi⟩ := hen ⟨_, h⟩
        apply hpt
        filter_upwards [eventually_ge_atTop i] with n hn
        simpa only [hi, mem_preimage] using ht n i hn
    · rintro _ (rfl | h)
      · refine ⟨H, Or.inl rfl, fun b hb y hy c hc ↦ ?_⟩
        rw [mul_assoc, ← emb_mul]
        exact hy _ (H.mul_mem hb hc)
      · obtain ⟨K, hk, hstable⟩ := s.property.stable _ h
        exact ⟨K, Or.inr hk, hstable⟩
  exact ⟨⟨_, hs⟩, ⟨subset_insert _ _, subset_insert _ _⟩,
    H, Or.inl rfl, _, Or.inl rfl, E, he', subset_rfl⟩

private abbrev Index := TopologyByExample.OmegaOne

private theorem prev (i : Index) (p : ∀ j < i, Stage)
    (h : ∀ a ha b hb, a ≤ b → (p a ha).val ≤ (p b hb).val) :
    ∃ s : Stage, ∀ j hj, (p j hj).val ≤ s.val := by
  classical
  let old (j : Iio i) := (p j.val j.property).val
  have : Countable (Iio i) := (TopologyByExample.OmegaOne.countable_Iio i).to_subtype
  let F := range tailSubgroup ∪ ⋃ j, (old j).1
  let P := range high ∪ ⋃ j, (old j).2
  have hf : F.Countable ∧ IsAdmissible F :=
    malykhin_prev_ok i
      (fun j hj ↦ ⟨_, (p j hj).property.small, (p j hj).property.adm⟩)
      (fun a ha b hb he ↦ (h a ha b hb he).1)
  have hs : Valid (F, P) := by
    refine ⟨hf.1, hf.2, (countable_range _).union (countable_iUnion fun j ↦
      (p j.val j.property).property.count), fun n ↦ Or.inl ⟨n, rfl⟩, ?_, ?_⟩
    · by_cases hn : Nonempty (Iio i)
      · obtain ⟨v, hv⟩ := glue (fun j ↦ (old j).2) (fun a b he ↦
          (h a.val a.property b.val b.property he).2)
          (fun j ↦ (p j.val j.property).property.compat)
        refine ⟨v, union_subset ?_ (iUnion_subset hv)⟩
        obtain ⟨j⟩ := hn
        rintro _ ⟨n, rfl⟩
        exact hv j ((p j.val j.property).property.tails n)
      · obtain ⟨v, hv⟩ := baseValid.compat
        exact ⟨v, union_subset hv (iUnion_subset fun j ↦ (hn ⟨j⟩).elim)⟩
    · rintro C (hC | hC)
      · obtain ⟨H, hh, ht⟩ := baseValid.stable _ hC
        exact ⟨H, Or.inl hh, ht⟩
      · obtain ⟨j, hj⟩ := mem_iUnion.mp hC
        obtain ⟨H, hh, ht⟩ := (p j.val j.property).property.stable _ hj
        exact ⟨H, Or.inr (mem_iUnion.mpr ⟨j, hh⟩), ht⟩
  exact ⟨⟨_, hs⟩, fun j hj ↦
    ⟨fun _ hH ↦ Or.inr (mem_iUnion.mpr ⟨⟨j, hj⟩, hH⟩),
      fun _ hC ↦ Or.inr (mem_iUnion.mpr ⟨⟨j, hj⟩, hC⟩)⟩⟩

/-- The transfinite construction considers every two-colouring. -/
private theorem chain (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ s : Index → Stage, Monotone (fun i ↦ (s i).val) ∧
      ∀ A : Set X, ∃ i, Decides (s i) A := by
  classical
  have card : #(Set X) ≤ #Index := by
    rw [mk_set, mk_omegaOne, ← ch, ← two_power_aleph0]
    exact power_le_power_left (by simp) mk_le_aleph0
  obtain ⟨e, he⟩ := exists_surj_of_le card
  let next (i : Index) (p : ∀ j < i, Stage) : Stage :=
    if h : ∀ a ha b hb, a ≤ b → (p a ha).val ≤ (p b hb).val then
      (extend (prev i p h).choose (e i)).choose
    else ⟨_, baseValid⟩
  let s : Index → Stage := WellFoundedLT.fix next
  have spec (i : Index) : (∀ j < i, (s j).val ≤ (s i).val) ∧ Decides (s i) (e i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      let p : ∀ j < i, Stage := fun j _ ↦ s j
      have hm : ∀ a ha b hb, a ≤ b → (p a ha).val ≤ (p b hb).val := by
        intro a ha b hb le
        rcases le.eq_or_lt with rfl | lt
        · exact le_rfl
        · exact (ih b hb).1 a lt
      have hs : s i = next i p := WellFoundedLT.fix_eq next i
      rw [hs]
      simp only [next, dite_eq_left hm]
      have step := (extend (prev i p hm).choose (e i)).choose_spec
      exact ⟨fun j hj ↦ ((prev i p hm).choose_spec j hj).trans step.1, step.2⟩
  refine ⟨s, fun i j h ↦ ?_, fun A ↦ ?_⟩
  · rcases h.eq_or_lt with rfl | h
    · exact le_rfl
    · exact (spec j).1 i h
  · obtain ⟨i, rfl⟩ := he A
    exact ⟨i, (spec i).2⟩

private theorem emb_mem {u : Ultrafilter B} {A : Set B} (h : A ∈ u) :
    emb '' A ∈ u.map emb := by
  change emb ⁻¹' (emb '' A) ∈ u
  exact mem_of_superset h (subset_preimage_image _ _)

private theorem nonmeasurable : RecentProgress2.IsUlamNonMeasurable X := by
  intro u h
  rcases u.le_cofinite_or_eq_pure with hu | hp
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (h (fun n ↦ {e n}ᶜ)
      (fun n ↦ hu (finite_singleton _).compl_mem_cofinite))
    obtain ⟨n, rfl⟩ := he x
    exact (mem_iInter.mp hx n rfl).elim
  · exact hp

private theorem joint (p q : Ultrafilter X)
    (h : ∀ A : Set X, ∃ C ∈ p, ∃ D ∈ q, ∃ E : Set X,
      (E = A ∨ E = Aᶜ) ∧ ∀ x ∈ C, ∀ y ∈ D, x * y ∈ E) :
    ContinuousAt (fun xy : Ultrafilter X × Ultrafilter X ↦ xy.1 * xy.2) (p, q) := by
  intro U hU
  change U ∈ 𝓝 (p * q) at hU
  obtain ⟨_, ⟨A, rfl⟩, ha, hsub⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
  obtain ⟨C, hc, D, hd, E, he, rect⟩ := h A
  have aux (r s : Ultrafilter X) (hr : C ∈ r) (hs : D ∈ s) : E ∈ r * s := by
    change ∀ᶠ x in r, ∀ᶠ y in s, x * y ∈ E
    filter_upwards [hr] with x hx
    filter_upwards [hs] with y hy using rect x hx y hy
  rcases he with rfl | rfl
  · apply mem_of_superset (prod_mem_nhds ((ultrafilter_isOpen_basic C).mem_nhds hc)
      ((ultrafilter_isOpen_basic D).mem_nhds hd))
    exact fun xy hxy ↦ hsub (aux xy.1 xy.2 hxy.1 hxy.2)
  · exact (Ultrafilter.compl_mem_iff_notMem.mp (aux p q hc hd) ha).elim

/-- Under CH the semigroup operation has a joint continuity point with both coordinates
free, on the Stone–Čech compactification of a countable abelian group (TBE-OP-2154). -/
public theorem op2154 (ch : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    RecentProgress2.HindmanStraussZfcJointContinuityPointBetaAbelianRemainder := by
  obtain ⟨s, hm, hdec⟩ := chain ch
  have : Nonempty Index := ⟨TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩⟩
  obtain ⟨p, hp⟩ := glue (fun i ↦ (s i).val.2) (fun _ _ h ↦ (hm h).2)
    (fun i ↦ (s i).property.compat)
  obtain ⟨u, hu⟩ := glue (fun i ↦ punct '' (s i).val.1)
    (fun _ _ h ↦ image_mono (hm h).1) (by
      intro i
      obtain ⟨_, u, _, _, _, _, _, hu⟩ := directions (s i)
      exact ⟨u, hu⟩)
  let i : Index := Classical.arbitrary _
  have fp (x : X) : p ≠ pure x := by
    intro he
    have ht : high (x.2.toAdd + 1) ∈ p := hp i ((s i).property.tails _)
    rw [he] at ht
    have hx : x.2.toAdd + 1 ≤ x.2.toAdd := mem_pure.mp ht
    omega
  have fq (x : X) : u.map emb ≠ pure x := by
    intro he
    have ht (n : ℕ) : ∃ b ∈ punct (tailSubgroup n), emb b = x := by
      have h : punct (tailSubgroup n) ∈ u :=
        hu i ⟨_, (s i).property.adm.1 n, rfl⟩
      have hm : emb '' punct (tailSubgroup n) ∈ u.map emb := emb_mem h
      rw [he] at hm
      exact mem_pure.mp hm
    obtain ⟨b, hb, rfl⟩ := ht 0
    obtain ⟨k, hk⟩ := Finset.ne_empty_iff_nonempty.mp
      (show b.s ≠ ∅ from fun e ↦ hb.2 (malykhinG_ext e))
    obtain ⟨c, hc, he⟩ := ht (k + 1)
    have eq : c = b := congrArg Prod.fst he
    exact hc.1 k (Nat.lt_succ_self _) (eq ▸ hk)
  refine ⟨X, inferInstance, (· * ·), nonmeasurable, fun _ _ _ ↦ Iff.rfl,
    ⟨p, fp⟩, ⟨u.map emb, fq⟩, joint p (u.map emb) ?_⟩
  intro A
  obtain ⟨j, H, hh, C, hc, E, he, hrect⟩ := hdec A
  have ht : punct H ∈ u := hu j ⟨H, hh, rfl⟩
  refine ⟨C, hp j hc, emb '' punct H, emb_mem ht,
    E, he, ?_⟩
  rintro x hx _ ⟨b, hb, rfl⟩
  exact hrect hx b hb.1

end TopologyByExample.OpenProblems.Resolved.JointContinuity
