/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformCells
public import TopologyByExample.Theorems.AlphaArity.Criteria
public import TopologyByExample.Theorems.SmallClasses

/-!
# A countable factor for each rule

All cells except the origin are isolated. At the origin one may remove
finitely many points and finitely many forbidden supports, retaining the
origin itself. A support gives a restriction on branch b exactly when the
rule forbids its answer at b.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Arity.Uniform

open TopologyByExample.Alpha.Matrix

/-- Every singleton and each copy of a forbidden support gives a
neighbourhood restriction. -/
def Test (M : Set Record) (T : Rule) (A : Set Cell) : Prop :=
  (∃ c, A = {c}) ∨ ∃ r ∈ M, ∃ b, ¬T b r.answer ∧ A = pack b '' r.support

/-- The common set of cells with the topology for the given rule. -/
def Point (_M : Set Record) (_T : Rule) := Cell

variable {M : Set Record} {T : Rule}

instance : Nonempty (Point M T) := ⟨origin⟩
instance : Countable (Point M T) := inferInstanceAs (Countable Cell)
instance : Nontrivial (Point M T) := inferInstanceAs (Nontrivial Cell)

instance : TopologicalSpace (Point M T) :=
  generateFrom {U | ∃ (x : Cell) (A : Set Cell), Test M T A ∧
    U = {y : Point M T | Near x y A}}

/-- Basic restrictions are neighbourhoods at their target. -/
theorem near_mem (x : Point M T) {A : Set Cell} (ha : Test M T A) :
    {y : Point M T | Near x y A} ∈ 𝓝 x := by
  refine IsOpen.mem_nhds ?_ (.inl rfl)
  exact isOpen_generateFrom_of_mem ⟨x, A, ha, rfl⟩

/-- Convergence of an arbitrary filter can be checked one test at a time. -/
theorem tendsto_iff {I : Type*} {l : Filter I} {x : Point M T} {u : I → Point M T} :
    Tendsto u l (𝓝 x) ↔ ∀ A, Test M T A → ∀ᶠ i in l, Near x (u i) A := by
  refine ⟨fun h _ ha ↦ h (near_mem x ha), fun h ↦ tendsto_nhds_generateFrom_iff.mpr ?_⟩
  rintro _ ⟨z, A, ha, rfl⟩ hx
  refine (h _ ha).mono fun i hi ↦ ?_
  change Near z x A at hx
  change Near z (u i) A
  rcases hx with rfl | hx
  · exact hi
  rcases hi with he | hi
  · rw [he]
    exact .inr hx
  exact .inr ⟨hx.1, hi.2⟩

instance : T1Space (Point M T) where
  t1 {x} := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
    refine mem_of_superset (near_mem y (.inl ⟨x, rfl⟩)) fun z hz ↦ ?_
    exact hz.elim (fun he ↦ he.symm ▸ hy) And.right

/-- Every point other than the origin is isolated. -/
theorem isolated {x : Point M T} (hx : x ≠ origin) : IsOpen ({x} : Set (Point M T)) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  intro y hy
  rw [mem_singleton_iff] at hy
  subst y
  exact mem_of_superset (near_mem x (.inl ⟨origin, rfl⟩)) fun _ h ↦
    h.resolve_right fun hz ↦ hx hz.1

/-- Every row on every branch converges in every factor. -/
theorem Complete.row (H : Complete M) (T : Rule) (b : Branch) (n : ℕ) :
    Tendsto (fun m ↦ pack b (n, m)) atTop (@nhds (Point M T) _ origin) := by
  refine tendsto_iff.mpr ?_
  rintro _ (⟨c, rfl⟩ | ⟨r, hr, w, -, rfl⟩)
  · have hi := (injective b).comp (Prod.mk_right_injective n)
    have hf := (finite_singleton c).preimage hi.injOn
    rw [← Nat.cofinite_eq_atTop]
    exact hf.eventually_cofinite_notMem.mono fun _ h ↦ .inr ⟨rfl, h⟩
  exact on_row (H.rows r hr) b w n

/-- The first nonzero row witnesses that the origin is nonisolated. -/
theorem Complete.almostDiscrete (H : Complete M) (T : Rule) :
    AlmostDiscreteSpace (Point M T) := by
  refine ⟨origin, fun ho ↦ ?_, fun _ hx ↦ isolated hx⟩
  obtain ⟨m, hm⟩ := ((H.row T ∅ 1).eventually (ho.eventually_mem (mem_singleton _))).exists
  have he : (1, m) = ((0, 0) : D) := congrArg Prod.fst (mem_singleton_iff.mp hm)
  exact Nat.one_ne_zero (congrArg Prod.fst he)

/-- Products of the countable spaces on the specified rules. -/
abbrev Product {J : Type} (M : Set Record) (S : J → Rule) := ∀ j, Point M (S j)

/-! ## Encoding coordinates of a product

An ultrafilter through the rows determines a branch in each coordinate.
On the limiting branch it can fail the neighbourhood condition for
supports of at most one answer, which the rule must permit.
-/

variable {J : Type} {S : J → Rule}
    {x : Product M S} {s : D → Product M S}

private theorem ultrafilter (hs : ∀ n, x ∈ closure (range fun m ↦ s (n, m))) :
    ∃ U : Ultrafilter D, (∀ n, ∀ᶠ d in (U : Filter D), n ≤ d.1) ∧
      ∀ j A, Test M (S j) A → ∀ᶠ d in (U : Filter D), Near (x j) (s d j) A := by
  classical
  let R := Σ j, {A // Test M (S j) A}
  have finite (n : ℕ) (T : Finset R) :
      ∃ m, ∀ t ∈ T, Near (x t.1) (s (n, m) t.1) t.2.val := by
    have ht : ∀ᶠ y in 𝓝 x, ∀ t ∈ T, Near (x t.1) (y t.1) t.2.val :=
      (Finset.eventually_all T).mpr fun t _ ↦ (continuous_apply t.1).continuousAt
        (near_mem (x t.1) t.2.property)
    obtain ⟨_, hy, m, rfl⟩ := mem_closure_iff_nhds.mp (hs n) _ ht
    exact ⟨m, hy⟩
  choose f hf using finite
  let w (p : ℕ × Finset R) := (p.1, f p.1 p.2)
  refine ⟨Ultrafilter.map w (Ultrafilter.of atTop), fun n ↦ ?_, fun j A ha ↦ ?_⟩
  · exact ((eventually_ge_atTop ((n, ∅) : ℕ × Finset R)).mono fun _ h ↦ h.1).filter_mono
      (Ultrafilter.of_le _)
  let t : R := ⟨j, A, ha⟩
  exact ((eventually_ge_atTop ((0, {t}) : ℕ × Finset R)).mono fun p h ↦
    hf p.1 p.2 t (h.2 (Finset.mem_singleton_self _))).filter_mono (Ultrafilter.of_le _)

/-- A coordinate can ignore at most one answer in the requests.
If any test would fail along the ultrafilter, take its answer.
Every support with another answer meets it only finitely. -/
private theorem exception (H : Complete M) {T : Rule} {U : Ultrafilter D}
    {u : D → Cell} {y : Cell} (b : Branch)
    (ht : ∀ A, Test M T A → ∀ᶠ d in (U : Filter D), Near y (u d) A) :
    ∃ e : Option Branch,
      (∀ t, e = some t → T b t) ∧
      ∀ r ∈ M, e ≠ some r.answer → ∀ᶠ d in (U : Filter D),
        Near y (u d) (pack b '' r.support) := by
  let good (r : Record) := ∀ᶠ d in (U : Filter D), Near y (u d) (pack b '' r.support)
  by_cases h : ∀ r ∈ M, good r
  · exact ⟨none, fun _ h ↦ (by cases h), fun r hr _ ↦ h r hr⟩
  obtain ⟨r, hr'⟩ := not_forall.mp h
  obtain ⟨hr, hr'⟩ := not_imp.mp hr'
  have ha : T b r.answer := by_contra fun hn ↦ hr'
    (ht _ (.inr ⟨r, hr, b, hn, rfl⟩))
  refine ⟨some r.answer, fun t he ↦ (Option.some.inj he) ▸ ha, fun s hs hn ↦ ?_⟩
  have hf := H.ad r hr s hs (fun he ↦ hn (congrArg some he))
  have he := finite_near (fun c ↦ ht _ (.inl ⟨c, rfl⟩)) (hf.image (pack b))
  refine (he.and (Ultrafilter.eventually_not.mpr hr')).mono fun d hd ↦ ?_
  refine hd.1.imp_right fun hx ↦ ⟨hx.1, fun hm ↦ ?_⟩
  have hm' : u d ∈ pack b '' r.support :=
    by_contra fun hh ↦ hd.2 (.inr ⟨hx.1, hh⟩)
  apply hx.2
  rw [image_inter (injective _)]
  exact ⟨hm', hm⟩

/-- Encode each coordinate by its limiting branch and at most one
exceptional answer. All exceptional answers are permitted. -/
theorem Complete.encode (H : Complete M) (hs : ∀ n, x ∈ closure (range fun m ↦ s (n, m))) :
    ∃ f : J → Datum, Possible M (range f) ∧
      ∀ j, (f j).target = x j ∧ (∀ d, (f j).cells d = s d j) ∧
        ∀ t, (f j).exception = some t → S j (f j).branch t := by
  obtain ⟨U, hu, ht⟩ := ultrafilter hs
  let b (j) := {i | ∀ᶠ d in (U : Filter D), i ∈ (show Cell from s d j).2}
  choose e he hw using fun j ↦ exception H (b j) (ht j)
  let f (j : J) : Datum := ⟨x j, (fun d ↦ s d j), b j, e j⟩
  refine ⟨f, ⟨U, hu, ?_⟩, fun j ↦ ⟨rfl, fun _ ↦ rfl, he j⟩⟩
  rintro _ ⟨j, rfl⟩
  refine ⟨fun c ↦ ht j _ (.inl ⟨c, rfl⟩), fun i ↦ decides U
    (fun d ↦ i ∈ (show Cell from s d j).2), fun r hr ↦ ?_⟩
  by_cases hb : e j = some r.answer
  · exact Eventually.of_forall fun _ h ↦ (h hb).elim
  exact (hw j r hr hb).mono fun _ h _ ↦ h

end TopologyByExample.Alpha.Arity.Uniform
