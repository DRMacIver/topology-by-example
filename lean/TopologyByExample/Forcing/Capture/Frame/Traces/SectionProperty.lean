/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Pass

/-!
# Reducing a section property to late, distinct parameters

Suppose a countable set suffices for the sections with distinct parameters
outside that set. If witnesses transfer along substitutions preserving the
last entry, a countable set suffices for all sections. The same induction
applies to hitting nonempty sections and to covering small sections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {P X H A D m n f : ZFSet.{u}}

/-- Inverse images belong to the model. -/
theorem pre_mem (hp : P ∈ V) (hf : f ∈ V) (ha : A ∈ V) : pre P f A ∈ V := by
  unfold pre
  exact sep_mem_of_definable (by zfdef [def_app, app_mem]) hp

/-- Inverse images of a fixed set are definable in the map. -/
theorem def_pre (hp : P ∈ V) (ha : A ∈ V) : Definable2 V fun Y f ↦ Y = pre P f A := by
  refine definable_op₁ (fun f ↦ pre P f A) (fun _ hf ↦ pre_mem hp hf ha) ?_
  have h : Definable2 V fun t f ↦ t ∈ P ∧ apply f t ∈ A := by zfdef [def_app, app_mem]
  exact h.of_iff fun _ _ ↦ by simp only [pre, ZFSet.mem_sep]

/-- Collect supports for all shorter problems obtained by substituting
parameters and constants in a fixed relation. -/
theorem compressed_supports {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 V R) (mono : ∀ {n A D C}, R n A D → D ⊆ C → R n A C)
    (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hh : H ∈ V) (hs : H ⊆ X) (hc : IsCountableIn V H) (ha : A ∈ borel V X (more m))
    (ih : ∀ B ∈ borel V X (more n), ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ R n B D) :
    ∃ C ∈ V, C ⊆ X ∧ IsCountableIn V C ∧ ∀ σ ∈ patterns m n H,
      ∃ f ∈ V, Pass V X m n σ f ∧ R n (pre (tuples V X (more n)) f A) C := by
  have hnv := trans (omega_mem (M := V)) hn
  have hmv := trans (omega_mem (M := V)) hm
  have hv := insert_mem hnv hnv
  have hv' := insert_mem hmv hmv
  have ht := tuples_mem _ hx _ hv
  have hav := trans (borel_mem _ hx _ hv') ha
  let S (σ D : ZFSet.{u}) := ∃ f ∈ V, Pass V X m n σ f ∧
    ∃ B ∈ V, B = pre (tuples V X (more n)) f A ∧ R n B D
  have hr : Definable2 V S := by
    unfold S
    zfdef [def_pass hx hmv hnv, hd, def_pre ht hav]
  obtain ⟨C, hv, hs', hc', h⟩ := witness_union (patterns_mem hm hn hh)
    (patterns_count hm hn hh hc) hx hr fun σ hσ ↦ by
      obtain ⟨f, hf, hp, he⟩ := pass_exists hx hm hn hh hs hσ
      have hb : pre (tuples V X (more n)) f A ∈ borel V X (more n) :=
        (Test.of_borel hx hv' ha).pull hx hv' hv hf hp.1 he
      obtain ⟨D, hd, hs, hc, h⟩ := ih _ hb
      exact ⟨_, hd, hs, hc, _, hf, hp, _, pre_mem ht hf hav, rfl, h⟩
  refine ⟨_, hv, hs', hc', fun _ hσ ↦ ?_⟩
  obtain ⟨D, -, hsub, f, hf, hpass, B, -, rfl, h⟩ := h _ hσ
  exact ⟨_, hf, hpass, mono h hsub⟩

/-- Induction on the number of parameters preceding a single section variable. -/
theorem sections_of_late (hx : X ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 V fun n A D ↦ ∀ t ∈ A, R n A D t)
    (mono : ∀ {n A D C t}, R n A D t → D ⊆ C → R n A C t)
    (late : ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ borel V X (more n),
      ∃ H ∈ V, H ⊆ X ∧ IsCountableIn V H ∧
        ∀ t ∈ A, Distinct n t → Avoids n t H → R n A H t)
    (pass : ∀ {m n H σ f t A u D}, Pass V X m n σ f → m ∈ ZFSet.omega → n ∈ ZFSet.omega →
      σ ∈ patterns m n H → t ∈ tuples V X (more m) → t ∈ A → u ∈ tuples V X n →
      Fills V m σ u (restrict t m) → (∀ j ∈ n, ∃ i ∈ m, apply u j = apply (restrict t m) i) →
      (∀ v ∈ pre (tuples V X (more n)) f A, R n (pre (tuples V X (more n)) f A) D v) →
      R m A D t) :
    ∀ n ∈ ZFSet.omega.{u}, ∀ A ∈ borel V X (more n),
      ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ ∀ t ∈ A, R n A D t := by
  intro n hn
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction l with
  | zero =>
    intro A ha
    obtain ⟨H, hh, hs, hc, h⟩ := late _ (zfNat_mem_omega 0) _ ha
    exact ⟨_, hh, hs, hc, fun _ ht ↦ h _ ht (fun _ he ↦ (ZFSet.notMem_empty _ he).elim)
      (fun _ he ↦ (ZFSet.notMem_empty _ he).elim)⟩
  | succ l ih =>
    intro A ha
    have hn := zfNat_mem_omega.{u} l
    have hm := zfNat_mem_omega.{u} (l + 1)
    obtain ⟨H, hh, hs, hc, h⟩ := late _ hm _ ha
    obtain ⟨C, hv, hs', hc', h'⟩ := compressed_supports hd
      (fun h he _ ht ↦ mono (h _ ht) he) hx hm hn hh hs hc ha ih
    refine ⟨_, union_mem hh hv, fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun h ↦ hs h)
      (fun h ↦ hs' h), isCountableIn_union hh hv hc hc', fun t ht ↦ ?_⟩
    by_cases hgood : Distinct (zfNat (l + 1)) t ∧ Avoids (zfNat (l + 1)) t H
    · exact mono (h t ht hgood.1 hgood.2) fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    have ht' := borel_sub hx (trans omega_mem (ZFSet.omega_succ hm)) ha ht
    have htf := (mem_tuples hx (ZFSet.omega_succ hm)).mp ht'
    have hf := restrict_func htf (old_index _)
    have hbad : ¬ (Distinct (zfNat (l + 1)) (restrict t (zfNat (l + 1))) ∧
        Avoids (zfNat (l + 1)) (restrict t (zfNat (l + 1))) H) := by
      have he : Same (zfNat (l + 1)) (restrict t (zfNat (l + 1))) t :=
        fun _ hi ↦ read_restrict htf (old_index _) hi
      exact fun h ↦ hgood ⟨he.distinct h.1, he.avoids h.2⟩
    obtain ⟨σ, hσ, u, hu, he, hr⟩ := compress hx hn ((mem_tuples hx hm).mpr hf) hbad
    obtain ⟨f, -, hp, hh⟩ := h' σ hσ
    exact mono (pass hp hm hn hσ ht' ht hu he hr hh) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

/-- Section witnesses for all patterns on a prefix, assuming the result at
the smaller arity. -/
theorem compressed_sections (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hh : H ∈ V) (hs : H ⊆ X) (hc : IsCountableIn V H) (ha : A ∈ borel V X (more m))
    (ih : ∀ B ∈ borel V X (more n), ∃ D ∈ V, D ⊆ X ∧ IsCountableIn V D ∧ Hits n B D) :
    ∃ C ∈ V, C ⊆ X ∧ IsCountableIn V C ∧ ∀ σ ∈ patterns m n H,
      ∃ f ∈ V, Pass V X m n σ f ∧ Hits n (pre (tuples V X (more n)) f A) C :=
  compressed_supports def_hits (fun h he _ ht ↦ (h _ ht).mono he) hx hm hn hh hs hc ha ih

/-- The Jensen vertex set has countable witnesses in all Borel sections. -/
theorem sections (c : Construction V) : Sections V c.X :=
  sections_of_late c.mem_X (R := Found) def_hits (fun h ↦ h.mono)
    (fun _ hn _ ha ↦ late_sections c hn ha) (fun hp ↦ hp.found c.mem_X)

end TopologyByExample.Forcing.CaptureTraces
