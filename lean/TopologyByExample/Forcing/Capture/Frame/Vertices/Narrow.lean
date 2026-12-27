/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Forest

/-!
# Simultaneous choices of leaves

A predense set may be tested on tuples whose entries are either old conditions or
particular leaves of a proposed fusion step. When no leaf occurs twice, narrow the leaves
so that the resulting tuple lies below a member of the predense set, after a suitable
refinement in the old coordinates. The conclusion persists under further narrowing,
so we may handle all the finitely many choices in turn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

variable {J D : ZFSet.{u}} {m : ℕ} {ι α : Type*}

/-- The designated leaves are distinct. Coordinates without a leaf are unrestricted. -/
def Separate (b : Fin m → Option ι) : Prop :=
  ∀ i j e, b i = some e → b j = some e → i = j

/-- The tuple of prescribed leaves and old conditions has a common refinement with `d`
which leaves the designated pieces unchanged. -/
def Meets (J : ZFSet.{u}) (q : Fin m → ZFSet.{u}) (b : Fin m → Option ι)
    (A : ι → ZFSet.{u}) (d : ZFSet.{u}) : Prop :=
  ∀ i, (b i = none → Common J (q i) (apply d (zfNat i.val))) ∧
    ∀ e, b i = some e → A e ⊆ apply d (zfNat i.val)

/-- The conclusion persists under further narrowing. -/
theorem Meets.mono {q : Fin m → ZFSet.{u}} {b : Fin m → Option ι} {A B : ι → ZFSet.{u}}
    {d : ZFSet.{u}} (h : Meets J q b A d) (hsub : ∀ e, B e ⊆ A e) : Meets J q b B d :=
  fun i ↦ ⟨(h i).1, fun e he _ hx ↦ (h i).2 e he (hsub e hx)⟩

private theorem narrow_one (hd : Predense J (zfNat m) D) {q : Fin m → ZFSet.{u}}
    (hq : ∀ i, q i ∈ J) {b : Fin m → Option ι} (hb : Separate b)
    {A : ι → ZFSet.{u}} (ha : ∀ e, A e ∈ J) :
    ∃ B : ι → ZFSet.{u}, (∀ e, B e ∈ J) ∧ (∀ e, B e ⊆ A e) ∧ ∃ d ∈ D, Meets J q b B d := by
  let f (i : Fin m) := (b i).elim (q i) A
  have hf (i) : f i ∈ J := by
    unfold f
    cases b i with
    | none => exact hq i
    | some e => exact ha e
  obtain ⟨d, hd, h⟩ := hd.2 _ (tuple_func hf)
  have hc := tuple_compatible.mp h
  have step (e : ι) : ∃ B ∈ J, B ⊆ A e ∧ ∀ i, b i = some e → B ⊆ apply d (zfNat i.val) := by
    by_cases h : ∃ i, b i = some e
    · obtain ⟨i, hi⟩ := h
      obtain ⟨B, hB, h₁, h₂⟩ := hc i
      have he : f i = A e := by simp [f, hi]
      exact ⟨B, hB, he ▸ h₁, fun j hj ↦ hb i j e hi hj ▸ h₂⟩
    exact ⟨_, ha e, fun _ h ↦ h, fun i hi ↦ (h ⟨i, hi⟩).elim⟩
  choose B hB h₁ h₂ using step
  refine ⟨B, hB, h₁, d, hd, fun i ↦ ⟨fun hi ↦ ?_, fun e he ↦ h₂ e i he⟩⟩
  have he : f i = q i := by simp [f, hi]
  exact he ▸ hc i

/-- A finite family of tests can be met by a simultaneous narrowing. -/
theorem Predense.narrow [Finite α] (hd : Predense J (zfNat m) D)
    {q : Fin m → ZFSet.{u}} (hq : ∀ i, q i ∈ J) (b : α → Fin m → Option ι)
    {A : ι → ZFSet.{u}} (ha : ∀ e, A e ∈ J) :
    ∃ B : ι → ZFSet.{u}, (∀ e, B e ∈ J) ∧ (∀ e, B e ⊆ A e) ∧
      ∀ a, Separate (b a) → ∃ d ∈ D, Meets J q (b a) B d := by
  have aux (H : Set α) (hh : H.Finite) (hsep : ∀ a ∈ H, Separate (b a)) :
      ∃ B : ι → ZFSet.{u}, (∀ e, B e ∈ J) ∧ (∀ e, B e ⊆ A e) ∧
        ∀ a ∈ H, ∃ d ∈ D, Meets J q (b a) B d := by
    induction H, hh using Set.Finite.induction_on with
    | empty => exact ⟨A, ha, fun _ _ h ↦ h, fun _ h ↦ h.elim⟩
    | @insert a H _ _ ih =>
      obtain ⟨B, hB, hba, h⟩ := ih fun x hx ↦ hsep x (Set.mem_insert_of_mem _ hx)
      obtain ⟨C, hc, hcb, h'⟩ := narrow_one hd hq (hsep a (Set.mem_insert _ _)) hB
      refine ⟨C, hc, fun i _ hx ↦ hba i (hcb i hx), fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact h'
      obtain ⟨d, hd, hd'⟩ := h x hx
      exact ⟨d, hd, hd'.mono hcb⟩
  exact aux {a | Separate (b a)} (Set.toFinite _) (fun _ h ↦ h)

end TopologyByExample.Forcing.CaptureVertices
