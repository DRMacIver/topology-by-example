/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Thread
public import TopologyByExample.Spaces.Krzempek.Parameter

/-!
# A row in place of each horizontal interval

Over a row point take all threads starting at its parameter. Descriptions
by branch strings give a quotient map from a compact product. This allows
the starting parameter to be replaced by any continuous reading of the row
which preserves the ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- Encode the base point and the thread beginning at its parameter. -/
def encode (u : Row × Code) := (u.1, run u.2 (parameter u.1))

@[fun_prop] theorem continuous_encode : Continuous encode :=
  continuous_fst.prodMk (continuous_pi fun n ↦
    continuous_run continuous_snd (parameter.continuous.comp continuous_fst) n)

/-- The space obtained by tripling the row at each level. -/
abbrev Space := ↥(range encode)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp (isCompact_range continuous_encode)

/-- A compatible metric on the tripled space. -/
abbrev spaceMetric : MetricSpace Space := TopologicalSpace.metrizableSpaceMetric _

/-- The quotient presentation. -/
def pack : C(Row × Code, Space) :=
  ⟨rangeFactorization encode, continuous_encode.subtype_mk _⟩

theorem pack_surjective : Surjective pack := by
  rintro ⟨_, u, rfl⟩
  exact ⟨u, rfl⟩

theorem pack_quotient : IsQuotientMap pack :=
  IsQuotientMap.of_surjective_continuous pack_surjective pack.continuous

/-- The base row point. -/
def base : C(Space, Row) := ⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩

/-- The `n`-th position along the thread. -/
def thread (n : ℕ) : C(Space, I) :=
  ⟨fun x ↦ x.val.2 n, (continuous_apply n).comp continuous_subtypeVal.snd⟩

@[simp] theorem base_pack (x : Row) (c : Code) : base (pack (x, c)) = x := rfl

@[simp] theorem thread_pack (n : ℕ) (x : Row) (c : Code) :
    thread n (pack (x, c)) = run c (parameter x) n := rfl

theorem thread_zero (z : Space) : thread 0 z = parameter (base z) := by
  obtain ⟨⟨x, c⟩, rfl⟩ := pack_surjective z
  rfl

theorem space_ext {z w : Space} (hb : base z = base w)
    (h : ∀ k, thread k z = thread k w) : z = w :=
  Subtype.ext (Prod.ext hb (funext h))

/-- The prescribed endpoint values for a reading of the row. -/
def Fixed (A : C(Row, I)) : Prop := A left = 0 ∧ A right = 1

/-- Read coordinate `n` of the string using a different starting map. -/
def readString (A : C(Row, I)) (n : ℕ) : C(Row × Code, I) :=
  ⟨fun u ↦ run u.2 (A u.1) n, continuous_run continuous_snd (A.continuous.comp continuous_fst) n⟩

theorem factors {A : C(Row, I)} (h : Fixed A) (n : ℕ) :
    FactorsThrough (readString A n) pack := by
  rintro ⟨x, c⟩ ⟨y, d⟩ he
  have hb : x = y := congrArg base he
  subst y
  change run c (A x) n = run d (A x) n
  have ht : run c (parameter x) n = run d (parameter x) n := congrArg (thread n) he
  by_cases hl : x = left
  · rwa [hl, h.1, ← parameter_left, ← hl]
  by_cases hr : x = right
  · rwa [hr, h.2, ← parameter_right, ← hr]
  exact run_congr (fun _ hk ↦ code_eq ht (mt parameter_zero.mp hl) (mt parameter_one.mp hr) hk) _

/-- The reading descends along the quotient. -/
def stage {A : C(Row, I)} (h : Fixed A) (n : ℕ) : C(Space, I) :=
  pack_quotient.lift (readString A n) (factors h n)

variable {A : C(Row, I)} (h : Fixed A)

@[simp] theorem stage_pack (n : ℕ) (x : Row) (c : Code) :
    stage h n (pack (x, c)) = run c (A x) n :=
  DFunLike.congr_fun (pack_quotient.lift_comp (readString A n) (factors h n)) (x, c)

theorem stage_surjective (hA : Surjective A) (n : ℕ) : Surjective (stage h n) := by
  intro s
  obtain ⟨c, t, ht⟩ := run_surjective n s
  obtain ⟨x, rfl⟩ := hA t
  exact ⟨pack (x, c), (stage_pack _ _ _ _).trans ht⟩

@[simp] theorem tent_stage (n : ℕ) (z : Space) :
    tent (stage h (n + 1) z) = stage h n z := by
  obtain ⟨⟨x, c⟩, rfl⟩ := pack_surjective z
  simp

end TopologyByExample.Krzempek
