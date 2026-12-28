/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Build
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The hereditarily finite configurations over a set of reals

The vertices are infinite sets, each consisting of ordered pairs of natural
numbers. We treat them as atoms when constructing finite configurations.
Induction over the construction characterizes the domain absolutely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X S T a b x : ZFSet.{u}}

/-- The hereditarily finite sets with vertices in `X` admitted as atoms. -/
structure HF (X S : ZFSet.{u}) : Prop where
  vertex : X ⊆ S
  domain : Domain S
  ind : ∀ P : ZFSet.{u} → Prop, (∀ x ∈ X, P x) →
    (∀ a, Small S a → (∀ x ∈ a, P x) → P a) → ∀ x ∈ S, P x

/-- Pairing two configurations gives a finite configuration. -/
theorem small_pair (d : Domain S) (ha : a ∈ S) (hb : b ∈ S) : Small S (ZFSet.pair a b) := by
  have hx : Small S {a} := Small.empty.insert ha
  have hy : Small S {a, b} := (Small.empty.insert hb).insert ha
  exact (Small.empty.insert (hy.mem d)).insert (hx.mem d)

/-- Each vertex of a Baire space is infinite as a set. -/
theorem infinite_real (h : ZFSet.IsFunc ZFSet.omega ZFSet.omega x) :
    ¬ {y | y ∈ x}.Finite := by
  intro hf
  let g (n : ℕ) := ZFSet.pair (zfNat n) (apply x (zfNat n))
  have hi : Function.Injective g := fun _ _ h ↦ zfNat_injective (ZFSet.pair_inj.mp h).1
  exact (Set.infinite_range_of_injective hi) (hf.subset (by
    rintro _ ⟨n, rfl⟩
    exact pair_apply_mem_of_isFunc h (zfNat_mem_omega n)))

namespace HF

/-- The domain is contained in any other domain with the same vertices. -/
theorem sub (h : HF X S) (h' : HF X T) : S ⊆ T :=
  fun _ hx ↦ h.ind (fun a ↦ a ∈ T) (fun _ h ↦ h'.vertex h)
    (fun _ ha ih ↦ h'.domain.finite ha.1 (fun _ h ↦ ih _ h)) _ hx

/-- The domain is uniquely determined by the vertices. -/
theorem unique (h : HF X S) (h' : HF X T) : S = T :=
  ZFSet.ext fun _ ↦ ⟨fun ha ↦ h.sub h' ha, fun ha ↦ h'.sub h ha⟩

/-- Every configuration is either a vertex or a finite set of configurations. -/
theorem cases (h : HF X S) (ha : a ∈ S) : a ∈ X ∨ Small S a :=
  h.ind (fun a ↦ a ∈ X ∨ Small S a) (fun _ hx ↦ .inl hx) (fun _ hs _ ↦ .inr hs) _ ha

/-- The vertices are precisely the infinite configurations. -/
theorem small (h : HF X S) (hx : X ⊆ omegaFunsIn V) (ha : a ∈ S) :
    Small S a ↔ a ∉ X :=
  ⟨fun hf he ↦ infinite_real (mem_omegaFunsIn.mp (hx he)).2 hf.1,
    fun hn ↦ (h.cases ha).resolve_left hn⟩

end HF

/-- Transitivity follows from closure under finite sets once the vertices are reals. -/
theorem domain_of_finite (hx : X ⊆ omegaFunsIn V) (hs : ∀ a, Small S a → a ∈ S)
    (hc : ∀ a ∈ S, a ∈ X ∨ Small S a) : Domain S := by
  have hn (n : ℕ) : Small S (zfNat n) := by
    induction n with
    | zero => exact Small.empty
    | succ n ih => exact ih.insert (hs _ ih)
  have hw : ZFSet.omega ⊆ S := by
    intro i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    exact hs _ (hn n)
  refine ⟨fun a ha ↦ ?_, fun _ hf h ↦ hs _ ⟨hf, h⟩⟩
  rcases hc _ ha with h | h
  · intro z hz
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ((mem_omegaFunsIn.mp (hx h)).2.1 hz)
    have h₁ : Small S {i} := Small.empty.insert (hw hi)
    have h₂ : Small S {i, j} := (Small.empty.insert (hw hj)).insert (hw hi)
    exact hs _ ((Small.empty.insert (hs _ h₂)).insert (hs _ h₁))
  exact h.2

/-- The hereditarily countable sets contain all vertices. -/
theorem vertices_hc (hx : X ⊆ omegaFunsIn V) : X ⊆ heredCardLtIn V (aleph1In V) := by
  have hr := isRegularCardinalIn_aleph1In (M := V)
  have hw := omega_mem_heredCardLtIn aleph1In_mem hr.1 omega_mem_aleph1In
  intro x he
  obtain ⟨hx, h⟩ := mem_omegaFunsIn.mp (hx he)
  exact subset_mem_heredCardLtIn_of_mem aleph1In_mem hr.1 hx
    (prod_mem_heredCardLtIn aleph1In_mem hr omega_mem_aleph1In hw hw) h.1

/-- Construct the domain inside the model. -/
theorem exists_hf (hv : X ∈ V) (hx : X ⊆ omegaFunsIn V) : ∃ S ∈ V, HF X S := by
  let U := heredCardLtIn V (aleph1In V)
  have hu := heredCardLtIn_mem (aleph1In_mem (M := V))
  have hr := isRegularCardinalIn_aleph1In (M := V)
  have hf {a} (ha : Small U a) : a ∈ U := by
    have hv := small_mem hu ha
    exact mem_heredCardLtIn_of_subset aleph1In_mem hr omega_mem_aleph1In hv ha.2
      ⟨_, omega_mem_aleph1In, isCountableIn_of_isFiniteIn hv (isFiniteIn_of_finite hv ha.1)⟩
  have hd : Definable2 V fun a y ↦ a = y := by zfdef
  have ho : Operation U Eq := fun a ha ↦ ⟨_, ⟨hf ha, rfl⟩, fun _ h ↦ h.2.symm⟩
  obtain ⟨S, hs, h, -⟩ := build hu hd ho hv (vertices_hc hx)
  have hc : ∀ a, Small S a → a ∈ S := fun a ha ↦
    h.closed.2.2 a ha a (hf ⟨ha.1, fun _ he ↦ h.closed.2.1 (ha.2 he)⟩) rfl
  have hi (P : ZFSet.{u} → Prop) (hb : ∀ x ∈ X, P x)
      (ht : ∀ a, Small S a → (∀ x ∈ a, P x) → P a) : ∀ x ∈ S, P x :=
    h.ind P hb (fun a ha ih _ _ he ↦ he ▸ ht a ha ih)
  exact ⟨_, hs, h.closed.1, domain_of_finite hx hc
    (hi _ (fun _ he ↦ .inl he) (fun _ ha _ ↦ .inr ha)), hi⟩

/-- The same domain belongs to every model with the same vertex set. -/
theorem HF.mem (h : HF X S) (hv : X ∈ V) (hx : X ⊆ omegaFunsIn V) : S ∈ V := by
  obtain ⟨T, ht, h'⟩ := exists_hf hv hx
  exact (h'.unique h) ▸ ht

end TopologyByExample.Forcing.CaptureFrame
