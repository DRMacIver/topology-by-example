/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Tasks
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Recursion with requests depending on the current state

At a successor step first try the auxiliary request computed from the
current state. Then fulfil the ordinary scheduled task. At a limit step
take the union of the earlier states.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A J C D H f j α β γ : ZFSet.{u}}

variable {Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {T : ZFSet.{u} → ZFSet.{u} → Prop}

/-- If an auxiliary choice is feasible in an extension, some such choice is included. -/
def Chosen (V : Set ZFSet.{u}) (A : ZFSet.{u})
    (Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (α C D : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, Add α C H → (∃ E ∈ A, C ⊆ E ∧ H ⊆ E) → ∃ H' ∈ V, Add α C H' ∧ H' ⊆ D

/-- A schedule, recording states just before the corresponding auxiliary request. -/
structure Schedule (V : Set ZFSet.{u}) [TransitiveModel V] (A C : ZFSet.{u})
    (Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (f : ZFSet.{u}) : Prop where
  /-- The sequence belongs to the model. -/
  mem : f ∈ V
  /-- There is a state at each countable ordinal. -/
  func : ZFSet.IsFunc (aleph1In V) A f
  /-- The initial requests are always included. -/
  initial : ∀ α ∈ aleph1In V, C ⊆ apply f α
  /-- The states increase. -/
  mono : ∀ β ∈ aleph1In V, ∀ α ∈ β, apply f α ⊆ apply f β
  /-- At every nonzero limit all requests already occurred earlier. -/
  low : ∀ α ∈ aleph1In V, IsLimitOrdinal α → ∀ z ∈ apply f α, ∃ β ∈ α, z ∈ apply f β
  /-- At each step the auxiliary request is handled first. -/
  chosen : ∀ α ∈ aleph1In V, Chosen V A Add α (apply f α) (apply f (insert α α))

namespace Schedule

/-- All values are states. -/
theorem state (h : Schedule V A C Add f) (hα : α ∈ aleph1In V) : apply f α ∈ A :=
  apply_mem_codomain h.func hα

/-- Any two stages of a schedule are comparable. -/
theorem comparable (h : Schedule V A C Add f) (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) :
    apply f α ⊆ apply f β ∨ apply f β ⊆ apply f α := by
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ) with h' | h' | h'
  · exact .inl (h.mono β hβ α h')
  · exact .inl (by rw [h'])
  · exact .inr (h.mono α hα β h')

end Schedule

/-- Produce an extension realizing a compatible auxiliary choice. -/
theorem choose_extension (V : Set ZFSet.{u}) (A : ZFSet.{u})
    (Add : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (α : ZFSet.{u}) (hc : C ∈ A) :
    ∃ D ∈ A, C ⊆ D ∧ Chosen V A Add α C D := by
  by_cases h : ∃ H ∈ V, Add α C H ∧ ∃ E ∈ A, C ⊆ E ∧ H ⊆ E
  · obtain ⟨H, hH, h, E, hE, h', hs⟩ := h
    exact ⟨_, hE, h', fun _ _ _ _ ↦ ⟨_, hH, h, hs⟩⟩
  exact ⟨_, hc, fun _ h ↦ h, fun H hH ha he ↦ (h ⟨H, hH, ha, he⟩).elim⟩

/-- A sequence of countable approximations handling both types of requests. -/
theorem schedule (hA : A ∈ V) (hc : C ∈ A) (hd : Definable3 V Add)
    (hclose : ∀ U ∈ V, IsCountableIn V U → (∃ i, i ∈ U) → U ⊆ A →
      Capture.Comparable (· ⊆ ·) U → ZFSet.sUnion U ∈ A)
    (ht : Tasks V J T) (hdo : ∀ a ∈ A, ∀ j ∈ J, ∃ b ∈ A, a ⊆ b ∧ T j b) :
    ∃ f, Schedule V A C Add f ∧ ∀ j ∈ J, ∃ α ∈ aleph1In V, T j (apply f α) := by
  obtain ⟨e, he, hef, hei⟩ := ht.size
  have h₁ := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hJ := ht.mem
  have hC := trans hA hc
  let Step (α r q : ZFSet.{u}) := (C ⊆ q ∧ ((∀ i ∈ α, insert i i ∈ α) → α ≠ ∅ →
      ∀ z ∈ q, ∃ β ∈ α, ∃ p ∈ A, ZFSet.pair β p ∈ r ∧ z ∈ p)) ∧
    ∀ β ∈ α, ∀ p ∈ A, ZFSet.pair β p ∈ r →
    p ⊆ q ∧ ((∀ i ∈ α, i ∈ β ∨ i = β) → Chosen V A Add β p q ∧
      ∀ j ∈ J, ZFSet.pair j β ∈ e → T j q)
  have hstep : Definable3 V Step := by unfold Step Chosen; zfdef [hd, ht.defn]
  have hchain {α r} (hα : ZFSet.IsOrdinal α) (hr : ZFSet.IsFunc α A r)
      (hs : ∀ β ∈ α, Step β (restrict r β) (apply r β)) :
      Capture.Comparable (· ⊆ ·) (ran r) := by
    intro p hp q hq
    obtain ⟨β, hβp⟩ := mem_ran.mp hp
    obtain ⟨γ, hγq⟩ := mem_ran.mp hq
    obtain ⟨hβ, hp⟩ := ZFSet.pair_mem_prod.mp (hr.1 hβp)
    obtain ⟨hγ, hq⟩ := ZFSet.pair_mem_prod.mp (hr.1 hγq)
    have hu := isFunction_of_isFunc hr
    rcases (hα.mem hβ).mem_trichotomous (hα.mem hγ) with h | h | h
    · left
      rw [← apply_eq_of_mem hu hγq]
      exact ((hs γ hγ).2 _ h _ hp (mem_restrict.mpr ⟨hβp, _, h, _, rfl⟩)).1
    · subst γ
      exact .inl (by rw [hu.2 _ _ _ hβp hγq])
    · right
      rw [← apply_eq_of_mem hu hβp]
      exact ((hs β hβ).2 _ h _ hq (mem_restrict.mpr ⟨hγq, _, h, _, rfl⟩)).1
  obtain ⟨f, hf, hsteps⟩ := exists_ord_seq_of_step h₁ ho hA hc hstep (by
    intro α hα r hr hf hs
    have hcount := hasInjectionIn_trans (ran_mem hr) (trans h₁ hα) omega_mem
      (hasInjectionIn_ran_of_func (trans h₁ hα) hr hf) (isCountableIn_of_mem_aleph1In hα)
    have hu := isFunction_of_isFunc hf
    have hbase : ∃ a ∈ A, C ⊆ a ∧
        (α ≠ ∅ → ∀ z ∈ a, ∃ β ∈ α, ∃ p ∈ A, ZFSet.pair β p ∈ r ∧ z ∈ p) ∧
        ∀ β ∈ α, ∀ p ∈ A, ZFSet.pair β p ∈ r → p ⊆ a := by
      rcases ZFSet.eq_empty_or_nonempty (ran r) with h | ⟨x, hx⟩
      · refine ⟨_, hc, fun _ h ↦ h, ?_, fun β _ p _ h' ↦ ?_⟩
        · intro hn
          obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty α).resolve_left hn
          obtain ⟨p, hp, -⟩ := hf.2 _ hβ
          exact (ZFSet.notMem_empty p (h ▸ mem_ran.mpr ⟨β, hp⟩)).elim
        exact (ZFSet.notMem_empty _ (h ▸ mem_ran.mpr ⟨β, h'⟩)).elim
      have hsub : ran r ⊆ A := by
        intro y hy
        obtain ⟨i, hi⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      have hi' := (ZFSet.pair_mem_prod.mp (hf.1 hi)).1
      have hinit : C ⊆ x := apply_eq_of_mem hu hi ▸ (hs i hi').1.1
      refine ⟨_, hclose _ (ran_mem hr) hcount ⟨_, hx⟩ hsub (hchain (ho.mem hα) hf hs),
        fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hx, hinit h⟩, ?_,
        fun β _ _ _ h' _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨β, h'⟩, h⟩⟩
      intro _ z hz
      obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨β, hβp⟩ := mem_ran.mp hp
      exact ⟨_, (ZFSet.pair_mem_prod.mp (hf.1 hβp)).1, _, hsub hp, hβp, hz⟩
    obtain ⟨a, ha, hinit, hlow, hupper⟩ := hbase
    by_cases h : ∃ β ∈ α, ∀ i ∈ α, i ∈ β ∨ i = β
    · obtain ⟨β, hβ, hh⟩ := h
      have hp := apply_mem_codomain hf hβ
      obtain ⟨D, hD, hsub, hadd⟩ := choose_extension V A Add β hp
      have hfinal : ∃ E ∈ A, D ⊆ E ∧ ∀ j ∈ J, ZFSet.pair j β ∈ e → T j E := by
        by_cases h : ∃ j ∈ J, ZFSet.pair j β ∈ e
        · obtain ⟨j, hj, h'⟩ := h
          obtain ⟨E, hE, hDE, hT⟩ := hdo D hD j hj
          exact ⟨E, hE, hDE, fun i hi hi' ↦ hei _ hj _ hi _ (ho.isTransitive _ hα hβ) h' hi' ▸ hT⟩
        exact ⟨D, hD, fun _ h ↦ h, fun i hi hi' ↦ (h ⟨i, hi, hi'⟩).elim⟩
      obtain ⟨E, hE, hDE, hT⟩ := hfinal
      refine ⟨E, hE, ⟨fun _ h ↦ hDE (hsub ((hs β hβ).1.1 h)), ?_⟩, fun γ hγ p hp h' ↦ ?_⟩
      · intro hcl
        rcases hh _ (hcl _ hβ) with h | h
        · exact (ZFSet.mem_irrefl _ ((ho.mem (ho.isTransitive _ hα hβ)).mem_trans
            (ZFSet.mem_insert _ _) h)).elim
        have h' := ZFSet.mem_insert β β
        rw [h] at h'
        exact (ZFSet.mem_irrefl β h').elim
      rcases hh γ hγ with h | rfl
      · have ht := ((hs β hβ).2 γ h p hp (mem_restrict.mpr ⟨h', _, h, _, rfl⟩)).1
        refine ⟨fun _ h ↦ hDE (hsub (ht h)), fun hn ↦ ?_⟩
        rcases hn _ hβ with hl | hl
        · exact (ZFSet.mem_irrefl _ (((ho.mem hα).mem hγ).isTransitive.mem_trans h hl)).elim
        exact (ZFSet.mem_irrefl _ (hl ▸ h)).elim
      obtain rfl := apply_eq_of_mem hu h'
      refine ⟨fun _ h ↦ hDE (hsub h), fun _ ↦ ⟨fun H hH hr hx ↦ ?_, hT⟩⟩
      obtain ⟨H', hH', hr', hx'⟩ := hadd H hH hr hx
      exact ⟨_, hH', hr', fun _ h ↦ hDE (hx' h)⟩
    exact ⟨a, ha, ⟨hinit, fun _ ↦ hlow⟩, fun β hβ p hp h' ↦ ⟨hupper β hβ p hp h',
      fun he ↦ (h ⟨β, hβ, he⟩).elim⟩⟩)
  obtain ⟨hf, hff⟩ := (mem_funsIn h₁ hA).mp hf
  have hnext {α} (hα : α ∈ aleph1In V) :=
    (hsteps _ (isLimitOrdinal_aleph1In.2.2 _ hα)).2 α (ZFSet.mem_insert _ _)
      _ (apply_mem_codomain hff hα) (mem_restrict.mpr
        ⟨pair_apply_mem_of_isFunc hff hα, _, ZFSet.mem_insert _ _, _, rfl⟩)
  have hlast (α : ZFSet.{u}) : ∀ i ∈ insert α α, i ∈ α ∨ i = α :=
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).symm
  refine ⟨f, ⟨hf, hff, fun _ h ↦ (hsteps _ h).1.1, fun β hβ α hα ↦ ?_, ?_,
    fun α hα ↦ ((hnext hα).2 (hlast α)).1⟩, ?_⟩
  · have h := ho.isTransitive _ hβ hα
    exact ((hsteps β hβ).2 α hα _ (apply_mem_codomain hff h)
      (mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hff h, _, hα, _, rfl⟩)).1
  · intro α hα hl z hz
    obtain ⟨β, hβ, p, -, hp, hz⟩ := (hsteps α hα).1.2 hl.2.2 hl.2.1 z hz
    have he := apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_restrict.mp hp).1
    exact ⟨_, hβ, he.symm ▸ hz⟩
  intro j hj
  obtain ⟨α, hα, -⟩ := hef.2 _ hj
  have hi := (ZFSet.pair_mem_prod.mp (hef.1 hα)).2
  exact ⟨_, isLimitOrdinal_aleph1In.2.2 _ hi, ((hnext hi).2 (hlast α)).2 j hj hα⟩

end TopologyByExample.Forcing.CaptureGuides
