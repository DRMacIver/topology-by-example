/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedBase
public import TopologyByExample.OpenProblems.Resolved.ObservedDense

/-!
# A compact test compatible with nonseparability

Copy the visible colour from each test point's decoded limit, inductively
on height. The decoder commutes with the exchanges of unused labels at
level zero. Thus for every point all but finitely many shears at that
level still yield the same visible colour.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide.View

variable {K H Y : Type} [Field K] [Group H] [MulAction H Y] {p : Y}

open scoped Classical in
private noncomputable def copy (b : Y → Color) (T : Y → Y) (r : Y → ℕ)
    (step : ∀ x, T x = x ∨ r (T x) < r x) (x : Y) : Fin 3 :=
  if _h : T x = x then (b x).1 else copy b T r step (T x)
termination_by r x
decreasing_by exact (step x).resolve_left _h

private theorem stable (b : Y → Color) (T : Y → Y) (r : Y → ℕ)
    (step : ∀ x, T x = x ∨ r (T x) < r x) (τ : Label → Label → H)
    (comm : ∀ a d x, T (τ a d • x) = τ a d • T x)
    (sparse : ∀ y a, ∃ k, ∀ᶠ d : Label in cofinite, b (τ a d • y) = k)
    (a : Label) (x : Y) :
    ∃ i, ∀ᶠ d : Label in cofinite, copy b T r step (τ a d • x) = i := by
  classical
  by_cases hx : T x = x
  · obtain ⟨k, hk⟩ := sparse x a
    refine ⟨k.1, ?_⟩
    filter_upwards [hk] with d hd
    have h : T (τ a d • x) = τ a d • x := by rw [comm, hx]
    rw [copy, dite_eq_left h, hd]
  obtain ⟨i, hi⟩ := stable b T r step τ comm sparse a (T x)
  refine ⟨i, ?_⟩
  filter_upwards [hi] with d hd
  have h : T (τ a d • x) ≠ τ a d • x :=
    fun e ↦ hx (MulAction.injective _ ((comm a d x).symm.trans e))
  rw [copy, dite_eq_right h, comm, hd]
termination_by r x
decreasing_by exact (step x).resolve_left hx

variable (A : View K H Y p) (G : Subgroup H)
    (τ : Label → Label → H) (ht : ∀ a b, A.π (τ a b) = (flip K a b).val)
    (sh : Label → G)
    (hs : ∀ a (x : V I K), A.π (sh a).val • x = x + x (0, 0) • basis K (0, a.val))

include hs in
private theorem shear_injective : Function.Injective sh := by
  intro a b e
  have h := congrArg (fun g : G ↦ A.π g.val • basis K (0 : I)) e
  simp only [hs, show basis K (0 : I) (0, 0) = 1 from Finsupp.single_eq_same,
    one_smul, add_right_inj] at h
  by_contra hn
  have ha : ((0 : ℕ), a.val) ≠ (0, b.val) := fun h ↦ hn (Subtype.ext (Prod.mk.inj h).2)
  have hh := congrArg (fun x : V I K ↦ x (0, a.val)) h
  simp [basis, Finsupp.single_eq_of_ne ha] at hh

include ht hs in
private theorem shear_eq (x : V I K) (hx : x ≠ 0) :
    ∃ a : Label, ∀ᶠ b : Label in cofinite, sh b • A.j x = τ a b • (sh a • A.j x) := by
  obtain ⟨u, hu⟩ := ((x.support.finite_toSet.image Prod.snd).insert 0).exists_notMem
  let a : Label := ⟨u, fun h ↦ hu (.inl h)⟩
  have ha : x (0, a.val) = 0 := Finsupp.notMem_support_iff.mp
    fun h ↦ hu (.inr (mem_image_of_mem Prod.snd h))
  have hn : A.π (sh a).val • x ≠ 0 := by
    intro h
    have h0 : A.π (sh a).val • (0 : V I K) = 0 := by simp [hs]
    exact hx (MulAction.injective _ (h.trans h0.symm))
  refine ⟨a, ?_⟩
  filter_upwards [unused x] with b hb
  change (sh b).val • A.j x = τ a b • ((sh a).val • A.j x)
  rw [A.act _ _ hx, A.act (sh a).val _ hx, A.act _ _ hn, ht, hs, hs]
  rw [Line.linear, map_add, map_smul, ← Line.linear _ x, flip_fixed a b ha hb,
    ← Line.linear _ (basis K (0, a.val)), flip_swap]

include ht hs in
/-- A sharp compact-open test and a dense open set missing each countable set. -/
public theorem color [Countable K] [Infinite K]
    (small : ∀ g : G, A.π g.val ∈ affine K)
    (hp : A.r p ≤ 1) (fix : ∀ a b, τ a b • p = p)
    (rep : ∀ y, (y = p ∧ ∀ a, sh a • y = y) ∨ ∃ x : V I K, x ≠ 0 ∧ A.j x = y) :
    ∃ (c : Y → Color) (S : Set Y), Rich G c univ ∧
      (∀ U ∈ @nhds Y (coarse G c) p, (S \ U).Finite) ∧
      (∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert p S, (c y).2 = 0) ∧
      (∀ g : G, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2) ∧
      ∀ D : Set Y, D.Countable → ∃ U : Set Y, @IsOpen Y (coarse G c) U ∧
        @Dense Y (coarse G c) U ∧ Disjoint D U := by
  classical
  obtain ⟨P⟩ := schedule K
  obtain ⟨S, T, M, drop, ordinary, read, rare, safe, sees, late, init, sym⟩ := A.tests P
  obtain ⟨d, hd⟩ := decoder_off K
  obtain ⟨b, hb, htab, hb'⟩ := A.sparse d hp (fun y ↦ (rep y).imp_left And.left) τ ht fix
  let c (x : Y) : Color :=
    (copy b T A.r drop x, if x ∈ M then 2 else if T x = x then (b x).2 else 0)
  have lower (x : Y) : (c x).1 = (c (T x)).1 := by
    by_cases h : T x = x
    · rw [h]
    · change copy b T A.r drop x = copy b T A.r drop (T x)
      rw [copy, dite_eq_right h]
  have rich : Rich G c univ := by
    refine realize_tables high_tendsto A.j A.reads (fun g : G ↦ A.π g.val)
      (A.inj.comp Subtype.val_injective) (fun g x h ↦ A.act _ _ h) d hd ?_
    intro u hu hu'
    obtain ⟨he, hm⟩ := ordinary _ (shifted_ne u.property) (off_axis u.property hu')
    rw [← htab u hu]
    unfold obs c
    rw [copy, dite_eq_left he, ite_eq_right hm, ite_eq_left he]
  refine ⟨c, S, rich, ?_, ?_, ?_, ?_, ?_⟩
  · let := coarse G c
    intro U hU
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨t, ht'⟩ := coarse_open.mp ho p hx
    refine (t.finite_toSet.biUnion fun g _ ↦ read g.val).subset ?_
    rintro x ⟨hx, hu⟩
    by_contra hn
    refine hu (hv (ht' fun g hg _ ↦ ?_))
    have he : T (g • x) = g • p := by_contra fun h ↦ hn (mem_biUnion hg ⟨hx, h⟩)
    rw [lower (g • x), he]
  · intro g
    refine ((rare g.val).union (late g.val)).subset ?_
    rintro x ⟨hx, hn⟩
    by_cases hm : g • x ∈ M
    · exact .inl ⟨hx, hm⟩
    refine .inr ⟨hx, fun h ↦ hn ?_⟩
    change (c (g • x)).2 = 0
    change T (g • x) ≠ g • x at h
    simp only [c, hm, ↓reduceIte, h]
  · intro x hx
    have hm := safe x hx
    rcases hx with rfl | hx
    · simp [c, hm, hb]
    · simp [c, hm, init x hx]
  · intro g hg
    obtain ⟨x, hx, hm⟩ := sees g.val (small g) (fun h ↦ hg (Subtype.ext h))
    exact ⟨x, hx, by change g • x ∈ M at hm; simp [c, hm]⟩
  have comm (a b : Label) : ∀ x, T (τ a b • x) = τ a b • T x := by
    refine sym _ (fun _ _ _ h ↦ by rw [ht]; exact flip_fits a b h) (A.inj ?_)
    rw [map_mul, map_one, ht]
    exact congrArg Subtype.val (flip_twice (K := K) a b)
  refine observed_dense rich sh (shear_injective A G sh hs) fun y ↦ ?_
  rcases rep y with ⟨_, hf⟩ | ⟨x, hx, rfl⟩
  · exact ⟨(c y).1, Eventually.of_forall fun a ↦ congrArg (fun z ↦ (c z).1) (hf a)⟩
  obtain ⟨a, ha⟩ := shear_eq A G τ ht sh hs x hx
  obtain ⟨i, hi⟩ := stable b T A.r drop τ comm hb' a (sh a • A.j x)
  refine ⟨i, ?_⟩
  filter_upwards [ha, hi] with b' he he'
  rw [he]
  exact he'

end TopologyByExample.OpenProblems.Resolved.Motion.Wide.View
