/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Stack
import Mathlib.Tactic

/-!
# The space constructed in one step

Long products of the spaces `⋃ c, cov i c ×ˢ C c` are attached to the base `K`. The result `K1` is
covered by a zero-dimensional space `K0` of the same kind. Finally a long product of `K0 × S` is
attached to `K1`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved

namespace Splits

/-- The limit of an ultrafilter on a compact Hausdorff space. -/
noncomputable def ultraLim (C : Type) [TopologicalSpace C] :
    Ultrafilter C → C := Ultrafilter.extend id

variable {C : Type} [TopologicalSpace C] [CompactSpace C] [T2Space C]

theorem continuous_ultraLim : Continuous (ultraLim C) := continuous_ultrafilter_extend _

omit [CompactSpace C] in
theorem ultraLim_pure (x : C) : ultraLim C (pure x) = x := ultrafilter_extend_pure _ x

theorem le_nhds_ultraLim (u : Ultrafilter C) : (u : Filter C) ≤ 𝓝 (ultraLim C u) := by
  have h : ultraLim C u = ultraLim C u := rfl
  have h1 := ultrafilter_extend_eq_iff.1 h
  rwa [Ultrafilter.map_id] at h1

theorem fine_ultraLim : Fine (ultraLim C) := fun O hO ↦
  ⟨{u | O ∈ u}, ⟨ultrafilter_isClosed_basic O, ultrafilter_isOpen_basic O⟩,
    fun u hu ↦ le_nhds_ultraLim u (hO.mem_nhds hu),
    fun u hu ↦ mem_closure_iff_ultrafilter.2 ⟨u, hu, le_nhds_ultraLim u⟩⟩

end Splits

namespace Stack

open Tails

variable (A : Stack)

/-- The part of the quotient which carries the set `C c`. -/
def cov (i : A.Idx) (c : A.ι) : Set (A.N i) := A.cls i '' {x | x.val.1 ∈ A.win i c}

theorem isClosed_cov (i : A.Idx) (c : A.ι) : IsClosed (A.cov i c) :=
  (((A.isClopen_win i c).1.preimage (by fun_prop : Continuous fun x : A.Zs (A.side i) ↦
    x.val.1)).isCompact.image (A.continuous_cls i)).isClosed

/-- The fibres of the pieces. -/
def fib (i : A.Idx) : Set (A.N i × A.S) := {q | ∃ c, q.1 ∈ A.cov i c ∧ q.2 ∈ A.C c}

theorem isClosed_fib (i : A.Idx) : IsClosed (A.fib i) := by
  have h : A.fib i = ⋃ c, A.cov i c ×ˢ A.C c := by
    ext q
    simp [fib]
  rw [h]
  exact isClosed_iUnion_of_finite fun c ↦ (A.isClosed_cov i c).prod (A.isClosed_C c)

/-- The fibres of the pieces, as spaces. -/
abbrev Fib (i : A.Idx) : Type := A.fib i

instance (i : A.Idx) : CompactSpace (A.Fib i) :=
  isCompact_iff_compactSpace.1 (A.isClosed_fib i).isCompact

/-- The projection of a piece to the base. -/
def gQ (i : A.Idx) (q : A.Fib i) : A.K := A.nu i q.val.1

theorem continuous_gQ (i : A.Idx) : Continuous (A.gQ i) := (A.continuous_nu i).comp (by fun_prop)

/-- The type whose cardinality determines the length of the first products. -/
abbrev T1 : Type := Bool × Set (Σ i, A.Fib i)

/-- The base with the first long products. -/
abbrev K1 : Type := Tails A.T1 A.gQ

instance : CompactSpace A.K1 := Tails.compactSpace A.continuous_gQ

instance : T2Space A.K1 := Tails.t2Space

instance (c : A.ι) : CompactSpace (A.C c) :=
  isCompact_iff_compactSpace.1 (A.isClosed_C c).isCompact

/-- The part of the doubled space which carries the set `C c`. -/
abbrev Win (i : A.Idx) (c : A.ι) : Type := {x : A.Zt // x.val.1 ∈ A.win i c}

theorem isClosed_winSet (i : A.Idx) (c : A.ι) : IsClosed {x : A.Zt | x.val.1 ∈ A.win i c} :=
  (A.isClopen_win i c).1.preimage (by fun_prop)

instance (i : A.Idx) (c : A.ι) : CompactSpace (A.Win i c) :=
  isCompact_iff_compactSpace.1 (A.isClosed_winSet i c).isCompact

/-- The zero-dimensional covers of the fibres. -/
abbrev Dz (j : A.Idx × A.ι) : Type := A.Win j.1 j.2 × Ultrafilter (A.C j.2)

/-- The projection of a zero-dimensional piece. -/
def gZ (j : A.Idx × A.ι) (d : A.Dz j) : A.Zt := d.1.val

theorem continuous_gZ (j : A.Idx × A.ι) : Continuous (A.gZ j) := by
  unfold gZ
  fun_prop

/-- The zero-dimensional cover of `K1`. -/
abbrev K0 : Type := Tails A.T1 A.gZ

instance : CompactSpace A.K0 := Tails.compactSpace A.continuous_gZ

instance : T2Space A.K0 := Tails.t2Space

/-- The projection of the doubled space. -/
def pr (x : A.Zt) : A.K := A.π x.val.1

theorem continuous_pr : Continuous A.pr := A.continuous_π.comp (by fun_prop)

/-- The point with the signs for one system only. -/
def restr (s : Bool) (x : A.Zt) : A.Zs s := ⟨(x.val.1, x.val.2 s), x.property s⟩

theorem continuous_restr (s : Bool) : Continuous (A.restr s) := by
  unfold restr
  fun_prop

theorem surjective_restr (s : Bool) : Function.Surjective (A.restr s) := by
  rintro ⟨⟨z, ε⟩, h⟩
  choose b hb using fun s' n ↦ A.mem_P s' n (A.π z)
  refine ⟨⟨(z, Function.update b s ε), fun s' n ↦ ?_⟩, ?_⟩
  · by_cases hs : s' = s
    · subst hs
      simpa using h n
    · simpa [Function.update_of_ne hs] using hb s' n
  · simp [restr]

/-- The map between the zero-dimensional piece and the piece. -/
noncomputable def up (j : A.Idx × A.ι) (d : A.Dz j) : A.Fib j.1 :=
  ⟨(A.cls j.1 (A.restr _ d.1.val), (Splits.ultraLim _ d.2).val),
    j.2, ⟨_, d.1.property, rfl⟩, (Splits.ultraLim _ d.2).property⟩

theorem continuous_up (j : A.Idx × A.ι) : Continuous (A.up j) := by
  refine .subtype_mk (.prodMk ?_ ?_) _
  · exact (A.continuous_cls j.1).comp ((A.continuous_restr _).comp (by fun_prop))
  · exact continuous_subtypeVal.comp (Splits.continuous_ultraLim.comp continuous_snd)

theorem gQ_up (j : A.Idx × A.ι) (d : A.Dz j) : A.pr (A.gZ j d) = A.gQ j.1 (A.up j d) := rfl

/-- The map of the zero-dimensional cover onto `K1`. -/
noncomputable def cover : A.K0 → A.K1 := Tails.map A.pr Prod.fst A.up A.gQ_up

theorem finite_fst (Φ : Finset A.Idx) : {j : A.Idx × A.ι | j.1 ∈ Φ}.Finite := by
  have h : {j : A.Idx × A.ι | j.1 ∈ Φ} = (Φ : Set A.Idx) ×ˢ (univ : Set A.ι) := by
    ext
    simp
  rw [h]
  exact Φ.finite_toSet.prod finite_univ

theorem continuous_cover : Continuous A.cover :=
  Tails.continuous_map A.continuous_gQ A.continuous_pr A.continuous_up A.finite_fst

@[simp] theorem cover_base (x : A.Zt) : A.cover (base _ x) = base _ (A.pr x) := rfl

@[simp] theorem cover_pt (a : Rank A.T1) (j : A.Idx × A.ι) (d : A.Dz j) :
    A.cover (pt _ a j d) = pt _ a j.1 (A.up j d) := Tails.map_pt _ _ _

theorem exists_up {i : A.Idx} (q : A.Fib i) : ∃ c d, A.up (i, c) d = q := by
  obtain ⟨⟨n, y⟩, c, ⟨x, hx, hn⟩, hy⟩ := q
  obtain ⟨z, rfl⟩ := A.surjective_restr _ x
  exact ⟨c, (⟨z, hx⟩, pure ⟨y, hy⟩), Subtype.ext (Prod.ext hn
    (congrArg Subtype.val (Splits.ultraLim_pure (C := A.C c) ⟨y, hy⟩)))⟩

theorem surjective_pr : Function.Surjective A.pr := by
  intro p
  obtain ⟨z, rfl⟩ := A.surjective_π p
  choose b hb using fun s n ↦ A.mem_P s n (A.π z)
  exact ⟨⟨(z, b), hb⟩, rfl⟩

theorem surjective_cover : Function.Surjective A.cover := by
  intro x
  rcases Tails.cases x with ⟨k, rfl⟩ | ⟨a, i, q, rfl⟩
  · obtain ⟨z, rfl⟩ := A.surjective_pr k
    exact ⟨base _ z, rfl⟩
  · obtain ⟨c, d, rfl⟩ := A.exists_up q
    exact ⟨pt _ a (i, c) d, A.cover_pt a (i, c) d⟩

/-- The projection of the last piece. -/
noncomputable def gX (_ : Unit) (d : A.K0 × A.S) : A.K1 := A.cover d.1

theorem continuous_gX (i : Unit) : Continuous (A.gX i) := A.continuous_cover.comp continuous_fst

/-- The type whose cardinality determines the length of the last product. -/
abbrev T2 : Type := Bool × Set (A.K0 × A.S)

/-- The space constructed in one step. -/
abbrev Next : Type := Tails A.T2 A.gX

instance : CompactSpace A.Next := Tails.compactSpace A.continuous_gX

instance : T2Space A.Next := Tails.t2Space

end Stack

end TopologyByExample.OpenProblems.Resolved
