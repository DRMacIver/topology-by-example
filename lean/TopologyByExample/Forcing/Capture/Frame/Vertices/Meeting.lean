/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Localization
import Mathlib.Data.Finset.Basic

/-!
# Joint meeting of predense families

For a sealed family and a finite tuple of distinct later vertices, use the
section for the earliest vertex of the tuple. Induction on the remaining
positions gives a member of the family containing the original tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m p t X Y D α β ξ η : ZFSet.{u}} {l : ℕ}

/-- The tuple has distinct entries. -/
def Distinct (m t : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, ∀ j ∈ m, apply t i = apply t j → i = j

/-- No entry of the tuple belongs to the specified set. -/
def Avoids (m t X : ZFSet.{u}) : Prop := ∀ i ∈ m, apply t i ∉ X

/-- The vertex tuple belongs to the rectangle of the tree tuple. -/
def On (m t p : ZFSet.{u}) : Prop := ∀ i ∈ m, InTreeBody (apply t i) (apply p i)

/-- Distinctness is definable. -/
theorem definable_distinct : Definable2 V Distinct := by
  unfold Distinct
  zfdef [def_app, app_mem]

/-- Avoidance is definable. -/
theorem definable_avoids : Definable3 V Avoids := by
  unfold Avoids
  zfdef [def_app, app_mem]

/-- Rectangle membership is definable. -/
theorem definable_on : Definable3 V On := by
  unfold On
  zfdef [def_app, app_mem, definable_body]

/-- Rectangle membership passes to weaker conditions. -/
theorem On.mono {q : ZFSet.{u}} (h : On m t p) (hle : Below m p q) : On m t q :=
  fun _ hi ↦ body_mono (h _ hi) (hle _ hi)

/-- Avoiding the larger set implies avoiding the smaller one. -/
theorem Avoids.mono (h : Avoids m t X) (hsub : Y ⊆ X) : Avoids m t Y :=
  fun _ hi h' ↦ h _ hi (hsub h')

namespace Construction

variable (c : Construction V)

/-- Membership in the set of vertices. -/
theorem mem_X_iff {x : ZFSet.{u}} : x ∈ c.X ↔
    ∃ ξ ∈ aleph1In V, point c.sequence ξ = x := mem_gather

/-- Each stage gives an element of the final set of vertices. -/
theorem point_mem (hξ : ξ ∈ aleph1In V) : point c.sequence ξ ∈ c.X :=
  c.mem_X_iff.mpr ⟨_, hξ, rfl⟩

/-- A vertex does not occur before it is chosen. -/
theorem point_ne (hη : η ∈ aleph1In V) (h : ξ ∈ η) : point c.sequence ξ ≠ point c.sequence η :=
  fun e ↦ (c.all.step _ hη).fresh (mem_gather.mpr ⟨_, h, e⟩)

/-- Vertices chosen at different ordinals are distinct. -/
theorem point_inj (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V)
    (h : point c.sequence ξ = point c.sequence η) : ξ = η := by
  rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous (isOrdinal_aleph1In.mem hη)
      with he | rfl | he
  · exact (c.point_ne hη he h).elim
  · rfl
  exact (c.point_ne hξ he h.symm).elim

private theorem meet_partial (I : Finset (Fin l)) (ht : Distinct (zfNat l) t)
    (hα : α ∈ aleph1In V) (hd : ZFSet.pair (zfNat l) D ∈ marks c.sequence α)
    (h : ∀ i ∈ I, ∃ ξ ∈ aleph1In V, α ∈ ξ ∧ point c.sequence ξ = apply t (zfNat i.val)) :
    ∃ d ∈ D, ∀ i ∈ I, InTreeBody (apply t (zfNat i.val)) (apply d (zfNat i.val)) := by
  induction I using Finset.strongInductionOn generalizing α D with
  | _ I ih =>
    rcases I.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
    · obtain ⟨d, hd, -⟩ := (c.sealed hα hd).nonempty c.forest (zfNat_mem_omega l)
      exact ⟨_, hd, by simp⟩
    let H : Set ZFSet.{u} := {ξ | ξ ∈ aleph1In V ∧ α ∈ ξ ∧
      ∃ i ∈ I, point c.sequence ξ = apply t (zfNat i.val)}
    obtain ⟨ξ, hξ, he, hpt⟩ := h i hi
    have hne : H.Nonempty := ⟨_, hξ, he, i, hi, hpt⟩
    let β := ZFSet.mem_wf.min H hne
    obtain ⟨hβ, hαβ, k, hk, hk'⟩ := ZFSet.mem_wf.min_mem H hne
    have hks := marks_earlier hαβ hd
    obtain ⟨hm, hdv, -⟩ := (c.segment hβ).seals.get hks
    obtain ⟨A, -, ha, hL⟩ := (c.all.step _ hβ).sections _ hm D hdv hks _ (index_mem k)
    have h' (j) (hj : j ∈ I.erase k) : ∃ η ∈ aleph1In V, β ∈ η ∧
        point c.sequence η = apply t (zfNat j.val) := by
      obtain ⟨hjk, hj⟩ := Finset.mem_erase.mp hj
      obtain ⟨η, hη, hαη, hpt⟩ := h j hj
      refine ⟨η, hη, ?_, hpt⟩
      rcases (isOrdinal_aleph1In.mem hβ).mem_trichotomous (isOrdinal_aleph1In.mem hη)
          with he | he | he
      · exact he
      · have he' := hpt.symm.trans ((congrArg (point c.sequence) he.symm).trans hk')
        exact (hjk (Fin.ext (zfNat_injective
          (ht _ (index_mem j) _ (index_mem k) he')))).elim
      exact (ZFSet.mem_wf.not_lt_min H ⟨hη, hαη, j, hj, hpt⟩ he).elim
    obtain ⟨q, hq, hq'⟩ := ih _ (Finset.erase_ssubset hk) hβ ha h'
    obtain ⟨d, hd, hb, hrest⟩ := hL q hq
    refine ⟨d, hd, fun j hj ↦ ?_⟩
    by_cases e : j = k
    · subst j
      rw [← hk']
      exact hb
    rw [← hrest _ (index_mem j) (fun he ↦ e (Fin.ext (zfNat_injective he)))]
    exact hq' _ (Finset.mem_erase.mpr ⟨e, hj⟩)

/-- Every predense family is met by all distinct tuples of sufficiently late vertices. -/
theorem meeting (hm : m ∈ ZFSet.omega) (hd : D ∈ V) (hD : Predense c.J m D) :
    ∃ β ∈ aleph1In V, ∀ t, ZFSet.IsFunc m c.X t → Distinct m t → Avoids m t (c.old β) →
      ∃ d ∈ D, On m t d := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨α, hα, E, -, hsub, -, he⟩ := c.thin hm hd hD
  refine ⟨_, isLimitOrdinal_aleph1In.2.2 _ hα, fun t ht hd ha ↦ ?_⟩
  obtain ⟨d, hd, h⟩ := c.meet_partial (l := l) Finset.univ hd hα he fun i _ ↦ by
    obtain ⟨ξ, hξ, h⟩ := c.mem_X_iff.mp (apply_mem_codomain ht (index_mem i))
    refine ⟨ξ, hξ, ?_, h⟩
    have hn : ξ ∉ insert α α := fun hi ↦ ha _ (index_mem i) (mem_gather.mpr ⟨_, hi, h⟩)
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hξ)
        with h' | rfl | h'
    · exact h'
    · exact (hn (ZFSet.mem_insert _ _)).elim
    exact (hn (ZFSet.mem_insert_of_mem _ h')).elim
  refine ⟨_, hsub hd, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  exact h i (Finset.mem_univ _)

end Construction

end TopologyByExample.Forcing.CaptureVertices
