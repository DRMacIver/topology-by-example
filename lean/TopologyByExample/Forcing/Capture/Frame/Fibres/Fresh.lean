/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.SectionProperty
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Uniform supports for countable sections

For a Borel relation on the Jensen vertices, a single countable set together
with the entries of each parameter tuple covers every countable section.
For late, distinct parameters the rectangular representation permits changing
the last entry within a tree body. Substitutions then cover the exceptional
prefixes without imposing distinctness on the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m n t u v A D E H σ f : ZFSet.{u}}

/-- Combine two countable sets of excluded vertices. -/
theorem union_exclusions (hx : X ∈ V) (hd : D ∈ cntSubsetsIn V X) (he : E ∈ cntSubsetsIn V X) :
    D ∪ E ∈ cntSubsetsIn V X := by
  obtain ⟨hd, hs, hc⟩ := (mem_cntSubsetsIn hx).mp hd
  obtain ⟨he, hs', hc'⟩ := (mem_cntSubsetsIn hx).mp he
  exact (mem_cntSubsetsIn hx).mpr ⟨union_mem hd he,
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs h) (fun h ↦ hs' h),
    isCountableIn_union hd he hc hc'⟩

/-- The entries of a finite tuple form an allowed set of exclusions. -/
theorem tuple_exclusions (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V X m) :
    ran t ∈ cntSubsetsIn V X := by
  have hv := trans (omega_mem (M := V)) hm
  have ht' := trans (tuples_mem _ hx _ hv) ht
  have hf := (mem_tuples hx hm).mp ht
  exact (mem_cntSubsetsIn hx).mpr ⟨ran_mem ht', fun _ h ↦ by
    obtain ⟨_, h⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2, isCountableIn_ran hv (countable_index hm) ht' hf⟩

/-- Agreement of the first entries is symmetric. -/
theorem Same.symm (h : Same n t u) : Same n u t := fun _ hi ↦ (h _ hi).symm

/-- Agreement of the first entries is transitive. -/
theorem Same.trans (h : Same n t u) (h' : Same n u v) : Same n t v :=
  fun _ hi ↦ (h _ hi).trans (h' _ hi)

/-- The final entries of tuples in `A` with this prefix escape every countable set. -/
def LargeLast (V : Set ZFSet.{u}) [TransitiveModel V] (X n A t : ZFSet.{u}) : Prop :=
  ∀ E ∈ cntSubsetsIn V X, ∃ u ∈ A, Same n t u ∧ apply u n ∉ E

/-- If the last entry avoids the support and the prefix then the section is large. -/
def FreshAt (V : Set ZFSet.{u}) [TransitiveModel V] (X n A D t : ZFSet.{u}) : Prop :=
  apply t n ∉ D → (∀ i ∈ n, apply t n ≠ apply t i) → LargeLast V X n A t

/-- A uniform countable support for the small sections of a relation. -/
def SupportsLast (V : Set ZFSet.{u}) [TransitiveModel V] (X n A D : ZFSet.{u}) : Prop :=
  ∀ t ∈ A, FreshAt V X n A D t

/-- In every finite arity all Borel relations have a uniform countable support
for the countable sections in their last variable. -/
def FreshSections (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ borel V X (more n),
    ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ SupportsLast V X n A D

/-- Largeness depends only on the prefix. -/
theorem LargeLast.of_same (h : LargeLast V X n A u) (he : Same n t u) :
    LargeLast V X n A t := by
  intro E hE
  obtain ⟨v, hv, huv, hf⟩ := h E hE
  exact ⟨_, hv, he.trans huv, hf⟩

/-- A larger support suffices. -/
theorem FreshAt.mono (h : FreshAt V X n A D t) (hs : D ⊆ E) : FreshAt V X n A E t :=
  fun he ↦ h fun hd ↦ he (hs hd)

/-- The support condition is first-order over the model. -/
theorem def_supportsLast (hx : X ∈ V) : Definable3 V (SupportsLast V X) := by
  have hv := cntSubsetsIn_mem hx
  unfold SupportsLast FreshAt LargeLast
  zfdef [def_same]

/-- Pulling back along a pattern that only deletes old entries preserves
freshness of the last coordinate. Each replacement final entry then pushes forward. -/
theorem Pass.freshAt (h : Pass V X m n σ f) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hσ : σ ∈ patterns m n H)
    (ht : t ∈ tuples V X (more m)) (ha : t ∈ A) (hu : u ∈ tuples V X n)
    (he : Fills V m σ u (restrict t m))
    (hr : ∀ j ∈ n, ∃ i ∈ m, apply u j = apply (restrict t m) i)
    (hh : SupportsLast V X n (pre (tuples V X (more n)) f A) D) :
    FreshAt V X m A D t := by
  intro hd hne E hE
  obtain ⟨v, hv, hvt, hvu⟩ := h.recover hx hm hn hσ ht hu he
  have hvn : apply v n = apply t m := by rw [← (h.2 v hv).2, hvt]
  have hd' : apply v n ∉ D := hvn.symm ▸ hd
  have hne' (j) (hj : j ∈ n) : apply v n ≠ apply v j := by
    obtain ⟨i, hi, hij⟩ := hr _ hj
    have htf := (mem_tuples hx (ZFSet.omega_succ hm)).mp ht
    rw [hvn, hvu _ hj, hij, read_restrict htf (old_index _) hi]
    exact hne i hi
  obtain ⟨w, hw, hvw, hwE⟩ := hh v (ZFSet.mem_sep.mpr ⟨hv, hvt.symm ▸ ha⟩) hd' hne' E hE
  obtain ⟨hw, ha'⟩ := ZFSet.mem_sep.mp hw
  refine ⟨_, ha', ?_, ?_⟩
  · rw [← hvt]
    exact fills_same (trans omega_mem hn) hσ (h.2 v hv).1 (h.2 w hw).1 hvw
  rwa [(h.2 w hw).2]

/-- Outside one initial segment, a final factor of a rectangle supplies
arbitrarily late replacements. -/
theorem late_fresh_sections (c : Construction V) (hn : n ∈ ZFSet.omega)
    (ha : A ∈ borel V c.X (more n)) :
    ∃ H ∈ V, H ⊆ c.X ∧ IsCountableIn V H ∧
      ∀ t ∈ A, Distinct n t → Avoids n t H → FreshAt V c.X n A H t := by
  have hm := ZFSet.omega_succ hn
  have hi := ZFSet.mem_insert n n
  obtain ⟨B, -, -, hB, β, hβ, hr⟩ := represent c hm ha
  refine ⟨_, c.mem_old hβ, c.old_sub hβ, c.count_old hβ, fun t ht hd hav hout hne E hE ↦ ?_⟩
  have ht' := borel_sub c.mem_X (trans omega_mem hm) ha ht
  have htf := (mem_tuples c.mem_X hm).mp ht'
  have htβ : Late c (more n) β t := ⟨ht', distinct_more hd hne, avoids_more hav hout⟩
  obtain ⟨p, hp, ho⟩ := (hr _ htβ).mp ht
  have he := (mem_cntSubsetsIn c.mem_X).mpr ⟨c.mem_old hβ, c.old_sub hβ, c.count_old hβ⟩
  obtain ⟨hk, hs, hc⟩ := (mem_cntSubsetsIn c.mem_X).mp
    (union_exclusions c.mem_X (union_exclusions c.mem_X hE he) (tuple_exclusions c.mem_X hm ht'))
  obtain ⟨x, hx, hx', hxp⟩ := c.fresh (apply_mem_codomain (hB _ hp) hi) hk hc hs
  obtain ⟨u, hu, hux, heu⟩ := replace_entry hm htf hi hx
  have he : Same n t u :=
    fun _ hj ↦ (heu _ (old_index _ hj) (fun e ↦ ZFSet.mem_irrefl _ (e ▸ hj))).symm
  have huβ : Late c (more n) β u := by
    refine ⟨(mem_tuples c.mem_X hm).mpr hu, distinct_more (he.distinct hd) ?_,
      avoids_more (he.avoids hav) ?_⟩
    · intro i hii
      rw [hux, ← he _ hii]
      rintro rfl
      exact hx' (ZFSet.mem_union.mpr
        (.inr (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc htf (old_index _ hii)⟩)))
    rw [hux]
    exact fun h ↦ hx' (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h))))
  refine ⟨u, (hr u huβ).mpr ⟨p, hp, fun i hii ↦ ?_⟩, he, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hii with rfl | hii
    · rwa [hux]
    rw [← he _ hii]
    exact ho _ (old_index _ hii)
  rw [hux]
  exact fun h ↦ hx' (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h))))

/-- The Jensen vertex set has uniform supports for countable Borel sections. -/
theorem freshSections (c : Construction V) : FreshSections V c.X :=
  sections_of_late c.mem_X (R := FreshAt V c.X) (def_supportsLast c.mem_X)
    (fun h ↦ h.mono) (fun _ hn _ ha ↦ late_fresh_sections c hn ha)
    (fun hp ↦ hp.freshAt c.mem_X)

end TopologyByExample.Forcing.CaptureTraces
