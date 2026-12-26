/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SymmetricSystems.Far
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.DiamondModels.SouslinStep
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.CohenSymmetry.Bounds

/-!
# A dichotomy for sets of points

Let `R` be a splitting relation of being far in the model `V` and let `T` be a Souslin tree none of
whose branches adds a free sequence for `R`. Suppose that infinite sets `b`, ordered by almost
inclusion, and nodes `s` of `T` decide that points `x` belong to a set. Then densely many pairs
`(b, t)` have one of two properties. Either no pair which is compatible with `(b, t)` puts a point
which contains `b` into the set, or `b` is in the closure of a countable set of points which are
put into the set by `(b, t)`.

Otherwise a recursion of length `ω₁` in the extension by a branch gives a free sequence.

* `exists_chain`: the recursion.
* `Points.exists_decision`: the dichotomy.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel CohenSymmetry

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b c f g x y α : ZFSet.{u}}

/-- If each countable sequence whose terms are related by `E` has a term after it, then there is
such a sequence of length `ω₁`. -/
theorem exists_chain {I E : ZFSet.{u}} (hI : I ∈ V) (hE : E ∈ V)
    (h : ∀ α ∈ aleph1In V, ∀ g ∈ V, ZFSet.IsFunc α I g →
      (∀ η ∈ α, ∀ ξ ∈ η, ZFSet.pair (apply g ξ) (apply g η) ∈ E) →
        ∃ y ∈ I, ∀ ξ ∈ α, ZFSet.pair (apply g ξ) y ∈ E) :
    ∃ g ∈ V, ZFSet.IsFunc (aleph1In V) I g ∧
      ∀ η ∈ aleph1In V, ∀ ξ ∈ η, ZFSet.pair (apply g ξ) (apply g η) ∈ E := by
  have h1 := aleph1In_mem (M := V)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨i, hi, -⟩ := h ∅ h0 ∅ (empty_mem V) ⟨ZFSet.empty_subset _, fun _ h ↦
    (ZFSet.notMem_empty _ h).elim⟩ fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have hp {β F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc β I F) (hξ : ξ ∈ β) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hξ)
  have hkey {β F η y : ZFSet.{u}} (hF : ZFSet.IsFunc β I F) (hβ : β.IsOrdinal) (hη : η ∈ β) :
      (∀ ξ ∈ η, ∀ z ∈ I, ZFSet.pair ξ z ∈ restrict F η → ZFSet.pair z y ∈ E) ↔
        ∀ ξ ∈ η, ZFSet.pair (apply F ξ) y ∈ E := by
    refine forall₂_congr fun ξ hξ ↦ ?_
    have hξβ := hβ.isTransitive _ hη hξ
    refine ⟨fun h ↦ h _ (apply_mem_codomain hF hξβ) (pair_mem_restrict.mpr ⟨hp hF hξβ, hξ⟩),
      fun h z _ hz ↦ ?_⟩
    rwa [← apply_eq_of_mem (isFunction_of_isFunc hF) (pair_mem_restrict.mp hz).1]
  obtain ⟨g, hg, hst⟩ := exists_ord_seq_of_step (M := V) h1 isOrdinal_aleph1In hI hi
    (Step := fun α r y ↦ ∀ ξ ∈ α, ∀ z ∈ I, ZFSet.pair ξ z ∈ r → ZFSet.pair z y ∈ E)
    (by zfdef) fun α hα r hr hrf hprev ↦ by
      have ho := isOrdinal_aleph1In.mem hα
      obtain ⟨y, hy, hys⟩ := h α hα r hr hrf fun η hη ↦ (hkey hrf ho hη).mp (hprev η hη)
      refine ⟨y, hy, fun ξ hξ z _ hz ↦ ?_⟩
      rw [← apply_eq_of_mem (isFunction_of_isFunc hrf) hz]
      exact hys ξ hξ
  obtain ⟨hg, hgf⟩ := (mem_funsIn h1 hI).mp hg
  exact ⟨g, hg, hgf, fun η hη ↦ (hkey hgf isOrdinal_aleph1In hη).mp (hst η hη)⟩

section Branch

variable (M : CTM.{u}) {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier T) {h : Set ZFSet.{u}}
  (hh : IsGeneric (b3SouslinTreePoset T hTM hT) h)

/-- A branch adds no function on a countable ordinal with values in a set of the ground model. -/
theorem branch_func_mem (hα : α ∈ aleph1In M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hf : f ∈ (M.extend _ hh).carrier) (hff : ZFSet.IsFunc α A f) : f ∈ M.carrier :=
  have hsub : M.carrier ⊆ (M.extend _ hh).carrier := subset_genericExtension _ hh.one_mem
  func_mem_of_sequences hsub hA
    (fun _ hg hgf ↦ souslinTree_sequence_mem M hTM hT hh hA hg hgf) hα hf hff

/-- Countably many nodes of a branch are below one node of it. -/
theorem branch_bound (hα : α ∈ aleph1In M.carrier) (hf : f ∈ (M.extend _ hh).carrier)
    (hff : ZFSet.IsFunc α T f) (hfh : ∀ ξ ∈ α, apply f ξ ∈ h) :
    ∃ t ∈ h, ∀ ξ ∈ α, apply f ξ ⊆ t := by
  have hle := @souslinTreePoset_le_iff M T hTM hT
  replace hf := branch_func_mem M hTM hT hh hα hTM hf hff
  have hp {ξ : ZFSet.{u}} (hξ : ξ ∈ α) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hξ)
  let P (ξ t : ZFSet.{u}) := ∃ s ∈ T, ZFSet.pair ξ s ∈ f ∧ s ⊆ t
  have hP : Definable2 M.carrier P := by zfdef
  have hQ : Definable1 M.carrier fun t ↦ ∀ ξ ∈ α, P ξ t ∨ ∀ y ∈ T, t ⊆ y → ¬ P ξ y := by
    have hαM := trans aleph1In_mem hα
    zfdef [hP]
  obtain ⟨t, ht, htP, -⟩ := hh.meets_definable_denseBelow hh.one_mem hQ fun q hq _ ↦ by
    obtain ⟨t, ht, hqt, h⟩ := hT.exists_settling hTM (trans aleph1In_mem hα)
      (isCountableIn_of_mem_aleph1In hα) hP (fun ξ _ y _ z _ hyz ⟨s, hs, hsf, h⟩ ↦
        ⟨s, hs, hsf, h.trans hyz⟩) hq
    exact ⟨t, ht, hle.mpr ⟨ht, hq, hqt⟩, h⟩
  refine ⟨t, ht, fun ξ hξ ↦ ?_⟩
  rcases htP ξ hξ with ⟨s, -, hs, hst⟩ | h'
  · rwa [apply_eq_of_mem (isFunction_of_isFunc hff) hs]
  · obtain ⟨r, -, hr, hr'⟩ := hh.directed ht (hfh ξ hξ)
    exact (h' r (hle.mp hr).1 (hle.mp hr).2.2 ⟨_, apply_mem_codomain hff hξ, hp hξ,
      (hle.mp hr').2.2⟩).elim

end Branch

/-- The code of a term of the free sequence: infinite sets `b` and `a`, a point `x` and a set
`A`. -/
private noncomputable def node (a b x A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair a b) (ZFSet.pair x A)

private theorem node_inj {a b x A a' b' x' A' : ZFSet.{u}} (h : node a b x A = node a' b' x' A') :
    a = a' ∧ b = b' ∧ x = x' ∧ A = A' := by
  obtain ⟨h, h'⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h'
  exact ⟨h₁, h₂, h₃, h₄⟩

/-- The components of a sequence of nodes belong to the model of the sequence. -/
private theorem exists_coords {S₁ S₂ S₃ : ZFSet.{u}} (h₁ : S₁ ∈ V) (h₂ : S₂ ∈ V) (h₃ : S₃ ∈ V)
    (hα : α ∈ V) (hg : g ∈ V) (hgi : IsFunction g) {a b x A : ZFSet.{u} → ZFSet.{u}}
    (hgz : ∀ ξ ∈ α, (a ξ ∈ S₁ ∧ b ξ ∈ S₁) ∧ x ξ ∈ S₂ ∧ A ξ ∈ S₃)
    (hgp : ∀ ξ ∈ α, ZFSet.pair ξ (node (a ξ) (b ξ) (x ξ) (A ξ)) ∈ g) :
    (∃ f ∈ V, ZFSet.IsFunc α S₁ f ∧ ∀ ξ ∈ α, apply f ξ = a ξ) ∧
      (∃ f ∈ V, ZFSet.IsFunc α S₁ f ∧ ∀ ξ ∈ α, apply f ξ = b ξ) ∧
      (∃ f ∈ V, ZFSet.IsFunc α S₂ f ∧ ∀ ξ ∈ α, apply f ξ = x ξ) ∧
      ∃ f ∈ V, ZFSet.IsFunc α S₃ f ∧ ∀ ξ ∈ α, apply f ξ = A ξ := by
  have hgu {ξ a' b' x' A' : ZFSet.{u}} (hξ : ξ ∈ α) (h : ZFSet.pair ξ (node a' b' x' A') ∈ g) :
      a ξ = a' ∧ b ξ = b' ∧ x ξ = x' ∧ A ξ = A' := node_inj (hgi.2 _ _ _ (hgp ξ hξ) h)
  refine ⟨?_, ?_, ?_, ?_⟩
  · obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable
      (P := fun ξ y ↦ ∃ b ∈ S₁, ∃ x ∈ S₂, ∃ A ∈ S₃,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair y b) (ZFSet.pair x A)) ∈ g) hα h₁ (by zfdef)
      fun ξ hξ ↦ ⟨a ξ, (hgz ξ hξ).1.1, b ξ, (hgz ξ hξ).1.2, x ξ, (hgz ξ hξ).2.1, A ξ,
        (hgz ξ hξ).2.2, hgp ξ hξ⟩
    exact ⟨f, hf, hff, fun ξ hξ ↦ let ⟨_, _, _, _, _, _, h⟩ := h ξ hξ; (hgu hξ h).1.symm⟩
  · obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable
      (P := fun ξ y ↦ ∃ a ∈ S₁, ∃ x ∈ S₂, ∃ A ∈ S₃,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair a y) (ZFSet.pair x A)) ∈ g) hα h₁ (by zfdef)
      fun ξ hξ ↦ ⟨b ξ, (hgz ξ hξ).1.2, a ξ, (hgz ξ hξ).1.1, x ξ, (hgz ξ hξ).2.1, A ξ,
        (hgz ξ hξ).2.2, hgp ξ hξ⟩
    exact ⟨f, hf, hff, fun ξ hξ ↦ let ⟨_, _, _, _, _, _, h⟩ := h ξ hξ; (hgu hξ h).2.1.symm⟩
  · obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable
      (P := fun ξ y ↦ ∃ a ∈ S₁, ∃ b ∈ S₁, ∃ A ∈ S₃,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair a b) (ZFSet.pair y A)) ∈ g) hα h₂ (by zfdef)
      fun ξ hξ ↦ ⟨x ξ, (hgz ξ hξ).2.1, a ξ, (hgz ξ hξ).1.1, b ξ, (hgz ξ hξ).1.2, A ξ,
        (hgz ξ hξ).2.2, hgp ξ hξ⟩
    exact ⟨f, hf, hff, fun ξ hξ ↦ let ⟨_, _, _, _, _, _, h⟩ := h ξ hξ; (hgu hξ h).2.2.1.symm⟩
  · obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable
      (P := fun ξ y ↦ ∃ a ∈ S₁, ∃ b ∈ S₁, ∃ x ∈ S₂,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair a b) (ZFSet.pair x y)) ∈ g) hα h₃ (by zfdef)
      fun ξ hξ ↦ ⟨A ξ, (hgz ξ hξ).2.2, a ξ, (hgz ξ hξ).1.1, b ξ, (hgz ξ hξ).1.2, x ξ,
        (hgz ξ hξ).2.1, hgp ξ hξ⟩
    exact ⟨f, hf, hff, fun ξ hξ ↦ let ⟨_, _, _, _, _, _, h⟩ := h ξ hξ; (hgu hξ h).2.2.2.symm⟩

namespace Points

variable {M : CTM.{u}} (Q : Points M.carrier) {T F : ZFSet.{u}} (hTM : T ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier T)

/-- No pair compatible with `(b, t)` puts a point which contains `b` into the set. -/
@[expose] def No (T F b t : ZFSet.{u}) : Prop :=
  ∀ b' ∈ infs M.carrier, Forcing.AlmostSubset b' b → ∀ x ∈ aleph1In M.carrier, ∀ s ∈ T,
    (s ⊆ t ∨ t ⊆ s) → ZFSet.pair b' (ZFSet.pair x s) ∈ F → b ∉ apply Q.k x

/-- The set `b` is in the closure of a countable set of points which `(b, t)` puts into the
set. -/
@[expose] def Yes (T F b t : ZFSet.{u}) : Prop :=
  ∃ c ∈ M.carrier, IsCountableIn M.carrier c ∧ c ⊆ aleph1In M.carrier ∧
    (∀ y ∈ c, ∃ s ∈ T, s ⊆ t ∧ ZFSet.pair b (ZFSet.pair y s) ∈ F) ∧ Q.family.InCl c b

/-- **The dichotomy.** -/
theorem exists_decision
    (hno : ∀ h (hh : IsGeneric (b3SouslinTreePoset T hTM hT) h),
      ¬ HasFreeSequenceOver M.carrier (M.extend _ hh).carrier Q.R)
    (hF : F ∈ M.carrier) (hmono : ∀ b ∈ infs M.carrier, ∀ b' ∈ infs M.carrier,
      ∀ z, Forcing.AlmostSubset b' b → ZFSet.pair b z ∈ F → ZFSet.pair b' z ∈ F)
    {b₀ t₀ : ZFSet.{u}} (hb₀ : b₀ ∈ infs M.carrier) (ht₀ : t₀ ∈ T) :
    ∃ b ∈ infs M.carrier, Forcing.AlmostSubset b b₀ ∧ ∃ t ∈ T, t₀ ⊆ t ∧
      (Q.No T F b t ∨ Q.Yes T F b t) := by
  by_contra! hcon
  obtain ⟨h, hh, hth⟩ := exists_generic M (b3SouslinTreePoset T hTM hT) ht₀
  have hle := @souslinTreePoset_le_iff M T hTM hT
  let N := (M.extend _ hh).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hh.one_mem
  have h1 := aleph1In_mem (M := M.carrier)
  have hi := infs_mem (V := M.carrier)
  have hP := powersetIn_mem (omega_mem (M := M.carrier))
  have hk := Q.k_mem
  have hR := Q.R_mem
  have he1 : aleph1In N = aleph1In M.carrier := souslinTree_aleph1In_eq M hTM hT hh
  have halm := definable2_almostSubset (M := M.carrier)
  have halm' := definable2_almostSubset (M := N)
  have hW := Q.tab_mem
  obtain ⟨H, hHN, hH⟩ : ∃ H ∈ N, ∀ t, t ∈ H ↔ t ∈ h :=
    ⟨_, genericSet_mem_genericExtension _ hh.toIsFilter, fun t ↦ mem_genericSet hh.subset⟩
  have hpair {β B f ξ : ZFSet.{u}} (hf : ZFSet.IsFunc β B f) (hξ : ξ ∈ β) :
      ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hξ)
  have hval {β B f ξ y : ZFSet.{u}} (hf : ZFSet.IsFunc β B f) (hy : ZFSet.pair ξ y ∈ f) :
      apply f ξ = y := apply_eq_of_mem (isFunction_of_isFunc hf) hy
  -- the nodes and their order
  let Z := ZFSet.prod (ZFSet.prod (infs M.carrier) (infs M.carrier))
    (ZFSet.prod (aleph1In M.carrier) (powersetIn M.carrier ZFSet.omega))
  have hZ : Z ∈ M.carrier := prod_mem (prod_mem hi hi) (prod_mem h1 hP)
  have hmZ {a b x A : ZFSet.{u}} : node a b x A ∈ Z ↔ (a ∈ infs M.carrier ∧ b ∈ infs M.carrier) ∧
      x ∈ aleph1In M.carrier ∧ A ∈ powersetIn M.carrier ZFSet.omega := by
    simp only [Z, node, ZFSet.pair_mem_prod]
  let Good (a b x A : ZFSet.{u}) := Forcing.AlmostSubset b a ∧ Forcing.AlmostSubset a b₀ ∧
    ZFSet.pair x a ∈ Q.tab ∧ ZFSet.pair A a ∈ Q.R ∧ ∃ s ∈ H, ZFSet.pair b (ZFSet.pair x s) ∈ F
  let I := ZFSet.sep (fun z ↦ ∃ a ∈ infs M.carrier, ∃ b ∈ infs M.carrier,
    ∃ x ∈ aleph1In M.carrier, ∃ A ∈ powersetIn M.carrier ZFSet.omega,
      z = ZFSet.pair (ZFSet.pair a b) (ZFSet.pair x A) ∧ Good a b x A) Z
  let E := ZFSet.sep (fun w ↦ ∃ a ∈ infs M.carrier, ∃ b ∈ infs M.carrier,
    ∃ x ∈ aleph1In M.carrier, ∃ A ∈ powersetIn M.carrier ZFSet.omega, ∃ a' ∈ infs M.carrier,
      ∃ b' ∈ infs M.carrier, ∃ x' ∈ aleph1In M.carrier,
        ∃ A' ∈ powersetIn M.carrier ZFSet.omega,
          w = ZFSet.pair (ZFSet.pair (ZFSet.pair a b) (ZFSet.pair x A))
            (ZFSet.pair (ZFSet.pair a' b') (ZFSet.pair x' A')) ∧ Forcing.AlmostSubset a' b ∧
              ZFSet.pair x A' ∈ Q.tab) (ZFSet.prod Z Z)
  have hIN : I ∈ N := by
    have := hsub hi; have := hsub h1; have := hsub hP; have := hsub hW; have := hsub hR
    have := hsub hF; have := hsub (trans hi hb₀)
    exact sep_mem_of_definable (by dsimp only [Good]; zfdef [halm']) (hsub hZ)
  have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef [halm]) (prod_mem hZ hZ)
  have hIZ : I ⊆ Z := ZFSet.sep_subset
  have hIm {a b x A : ZFSet.{u}} : node a b x A ∈ I ↔ node a b x A ∈ Z ∧ Good a b x A := by
    refine ZFSet.mem_sep.trans (and_congr_right fun h ↦ ⟨?_, fun hg ↦ ?_⟩)
    · rintro ⟨a, -, b, -, x, -, A, -, he, hg⟩
      obtain ⟨rfl, rfl, rfl, rfl⟩ := node_inj he
      exact hg
    · obtain ⟨⟨ha, hb⟩, hx, hA⟩ := hmZ.mp h
      exact ⟨a, ha, b, hb, x, hx, A, hA, rfl, hg⟩
  have hIex {z : ZFSet.{u}} (hz : z ∈ I) : ∃ a b x A, z = node a b x A :=
    let ⟨_, a, _, b, _, x, _, A, _, he, _⟩ := ZFSet.mem_sep.mp hz; ⟨a, b, x, A, he⟩
  have hEm {a b x A a' b' x' A' : ZFSet.{u}} (hz : node a b x A ∈ Z) (hz' : node a' b' x' A' ∈ Z) :
      ZFSet.pair (node a b x A) (node a' b' x' A') ∈ E ↔
        Forcing.AlmostSubset a' b ∧ ZFSet.pair x A' ∈ Q.tab := by
    refine ZFSet.mem_sep.trans ⟨?_, fun hg ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hz'⟩, ?_⟩⟩
    · rintro ⟨-, a, -, b, -, x, -, A, -, a', -, b', -, x', -, A', -, he, hg⟩
      obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl, rfl, rfl⟩ := node_inj he
      obtain ⟨rfl, rfl, rfl, rfl⟩ := node_inj he'
      exact hg
    · obtain ⟨⟨ha, hb⟩, hx, hA⟩ := hmZ.mp hz
      obtain ⟨⟨ha', hb'⟩, hx', hA'⟩ := hmZ.mp hz'
      exact ⟨a, ha, b, hb, x, hx, A, hA, a', ha', b', hb', x', hx', A', hA', rfl, hg⟩
  obtain ⟨g, hgN, hgf, hgE⟩ := exists_chain hIN (hsub hE) fun α hα g hgN hgf hgE ↦ by
    rw [he1] at hα
    have hαM := trans h1 hα
    have hαo := isOrdinal_aleph1In.mem hα
    have hgZ : ZFSet.IsFunc α Z g := ⟨fun z hz ↦ by
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hIZ hy⟩, hgf.2⟩
    have hg := branch_func_mem M hTM hT hh hα hZ hgN hgZ
    choose! a b x A hgn using fun ξ (hξ : ξ ∈ α) ↦ hIex (apply_mem_codomain hgf hξ)
    have hgp {ξ : ZFSet.{u}} (hξ : ξ ∈ α) : ZFSet.pair ξ (node (a ξ) (b ξ) (x ξ) (A ξ)) ∈ g :=
      hgn ξ hξ ▸ hpair hgf hξ
    have hgI {ξ : ZFSet.{u}} (hξ : ξ ∈ α) := hIm.mp (hgn ξ hξ ▸ apply_mem_codomain hgf hξ)
    have hgz {ξ : ZFSet.{u}} (hξ : ξ ∈ α) := hmZ.mp (hgI hξ).1
    have hgE' {ξ η : ZFSet.{u}} (hη : η ∈ α) (hξη : ξ ∈ η) :
        Forcing.AlmostSubset (a η) (b ξ) ∧ ZFSet.pair (x ξ) (A η) ∈ Q.tab := by
      have hξ := hαo.isTransitive _ hη hξη
      have := hgE η hη ξ hξη
      rwa [hgn ξ hξ, hgn η hη, hEm (hgI hξ).1 (hgI hη).1] at this
    -- the components of the sequence
    obtain ⟨-, ⟨β, hβ, hβf, hβb⟩, ⟨χ, hχ, hχf, hχx⟩, -⟩ := exists_coords hi h1 hP hαM hg
      (isFunction_of_isFunc hgf) (fun ξ hξ ↦ hgz hξ) fun ξ hξ ↦ hgp hξ
    obtain ⟨σ, hσ, hσf, hσs⟩ : ∃ σ ∈ N, ZFSet.IsFunc α T σ ∧
        ∀ ξ ∈ α, apply σ ξ ∈ h ∧ ZFSet.pair (b ξ) (ZFSet.pair (x ξ) (apply σ ξ)) ∈ F := by
      have := hsub hi; have := hsub h1; have := hsub hF; have := hsub hβ; have := hsub hχ
      obtain ⟨σ, hσ, hσf, h⟩ := exists_selector_of_definable (M := N)
        (P := fun ξ s ↦ s ∈ H ∧ ∃ b ∈ infs M.carrier, ∃ x ∈ aleph1In M.carrier,
          ZFSet.pair ξ b ∈ β ∧ ZFSet.pair ξ x ∈ χ ∧ ZFSet.pair b (ZFSet.pair x s) ∈ F)
        (hsub hαM) (hsub hTM) (by zfdef) fun ξ hξ ↦ by
          obtain ⟨-, -, -, -, s, hs, hsF⟩ := (hgI hξ).2
          exact ⟨s, hh.subset ((hH s).mp hs), hs, b ξ, (hgz hξ).1.2, x ξ, (hgz hξ).2.1,
            hβb ξ hξ ▸ hpair hβf hξ, hχx ξ hξ ▸ hpair hχf hξ, hsF⟩
      refine ⟨σ, hσ, hσf, fun ξ hξ ↦ ?_⟩
      obtain ⟨hs, b', -, x', -, hb', hx', hF'⟩ := h ξ hξ
      rw [← hβb ξ hξ, ← hχx ξ hξ, hval hβf hb', hval hχf hx']
      exact ⟨(hH _).mp hs, hF'⟩
    -- a lower bound of the sets and of the nodes of the tree
    obtain ⟨q, hq, hq₀, hqb⟩ := exists_lower_chain hα hβ hβf hb₀
      (fun ξ hξ ↦ hβb ξ hξ ▸ (hgI hξ).2.1.trans (hgI hξ).2.2.1 (infs_omega (hgz hξ).1.2))
      fun η hη ξ hξ ↦ by
        rw [hβb η hη, hβb ξ (hαo.isTransitive _ hη hξ)]
        exact (hgI hη).2.1.trans (hgE' hη hξ).1 (infs_omega (hgz hη).1.2)
    replace hqb : ∀ ξ ∈ α, Forcing.AlmostSubset q (b ξ) := fun ξ hξ ↦ hβb ξ hξ ▸ hqb ξ hξ
    obtain ⟨t₁, ht₁, hσt⟩ := branch_bound M hTM hT hh hα hσ hσf fun ξ hξ ↦ (hσs ξ hξ).1
    obtain ⟨t, ht, htt₁, htt₀⟩ := hh.directed ht₁ hth
    have htT := hh.subset ht
    -- the set `q` is not in the closure of the earlier points
    have hncl : ¬ Q.family.InCl (ran χ) q := fun hcl ↦ by
      refine (hcon q hq hq₀ t htT (hle.mp htt₀).2.2).2 ⟨ran χ, ran_mem hχ,
        isCountableIn_of_hasInjectionIn (ran_mem hχ) hαM (hasInjectionIn_ran_of_func hαM hχ hχf)
          (isCountableIn_of_mem_aleph1In hα), fun y hy ↦ ?_, fun y hy ↦ ?_, hcl⟩
      · obtain ⟨ξ, hξ⟩ := mem_ran.mp hy
        exact (ZFSet.pair_mem_prod.mp (hχf.1 hξ)).2
      · obtain ⟨ξ, hξy⟩ := mem_ran.mp hy
        have hξ := (ZFSet.pair_mem_prod.mp (hχf.1 hξy)).1
        obtain rfl : x ξ = y := (hχx ξ hξ).symm.trans (hval hχf hξy)
        exact ⟨_, apply_mem_codomain hσf hξ, (hσt ξ hξ).trans (hle.mp htt₁).2.2,
          hmono _ (hgz hξ).1.2 q hq _ (hqb ξ hξ) (hσs ξ hξ).2⟩
    obtain ⟨a', ha', haq, A', hA', hAR, hAx⟩ := not_not.mp hncl
    have haM := trans hi ha'
    have ha₀ : Forcing.AlmostSubset a' q := .of_subset haq
    -- a new point
    obtain ⟨t', ht', ⟨b', hb', hba, x', hx', hxa, s, hs, hst, hsF⟩, -⟩ :=
      hh.meets_definable_denseBelow ht (Q := fun t ↦ ∃ b' ∈ infs M.carrier,
        Forcing.AlmostSubset b' a' ∧ ∃ x ∈ aleph1In M.carrier, ZFSet.pair x a' ∈ Q.tab ∧
        ∃ s ∈ T, s ⊆ t ∧
          ZFSet.pair b' (ZFSet.pair x s) ∈ F) (by zfdef [halm]) fun p hp hpt ↦ by
        have hn := (hcon a' ha' (ha₀.trans hq₀ (infs_omega ha')) p hp
          ((hle.mp htt₀).2.2.trans (hle.mp hpt).2.2)).1
        unfold No at hn
        push Not at hn
        obtain ⟨b', hb', hba, x', hx', s, hs, hsp, hsF, hxa⟩ := hn
        rcases hsp with h | h
        · exact ⟨p, hp, (b3SouslinTreePoset T hTM hT).le_refl p hp, b', hb', hba, x', hx',
            Q.mem_tab.mpr ⟨hx', hxa⟩, s, hs, h, hsF⟩
        · exact ⟨s, hs, hle.mpr ⟨hs, hp, h⟩, b', hb', hba, x', hx',
            Q.mem_tab.mpr ⟨hx', hxa⟩, s, hs, fun _ h ↦ h, hsF⟩
    have hyZ : node a' b' x' A' ∈ Z := hmZ.mpr ⟨⟨ha', hb'⟩, hx', hA'⟩
    refine ⟨node a' b' x' A', hIm.mpr ⟨hyZ, hba, ha₀.trans hq₀ (infs_omega ha'), hxa, hAR, s,
      (hH s).mpr (hh.upward ht' hs (hle.mpr ⟨hh.subset ht', hs, hst⟩)), hsF⟩, fun ξ hξ ↦ ?_⟩
    rw [hgn ξ hξ, hEm (hgI hξ).1 hyZ]
    exact ⟨ha₀.trans (hqb ξ hξ) (infs_omega ha'), Q.mem_tab.mpr ⟨(hgz hξ).2.1,
      hAx _ (mem_ran.mpr ⟨ξ, hχx ξ hξ ▸ hpair hχf hξ⟩)⟩⟩
  -- the free sequence
  rw [he1] at hgf hgE
  choose! a b x A hgn using fun ξ (hξ : ξ ∈ aleph1In M.carrier) ↦ hIex (apply_mem_codomain hgf hξ)
  have hgp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) :
      ZFSet.pair ξ (node (a ξ) (b ξ) (x ξ) (A ξ)) ∈ g := hgn ξ hξ ▸ hpair hgf hξ
  have hgI {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) :=
    hIm.mp (hgn ξ hξ ▸ apply_mem_codomain hgf hξ)
  have hgz {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) := hmZ.mp (hgI hξ).1
  have hgE' {ξ η : ZFSet.{u}} (hη : η ∈ aleph1In M.carrier) (hξη : ξ ∈ η) :
      Forcing.AlmostSubset (a η) (b ξ) ∧ ZFSet.pair (x ξ) (A η) ∈ Q.tab := by
    have hξ := isOrdinal_aleph1In.isTransitive _ hη hξη
    have := hgE η hη ξ hξη
    rwa [hgn ξ hξ, hgn η hη, hEm (hgI hξ).1 (hgI hη).1] at this
  obtain ⟨⟨Y, hY, hYf, hYa⟩, -, -, X, hX, hXf, hXA⟩ := exists_coords (hsub hi) (hsub h1)
    (hsub hP) (hsub h1) hgN (isFunction_of_isFunc hgf) (fun ξ hξ ↦ hgz hξ) fun ξ hξ ↦ hgp hξ
  replace hYf : ZFSet.IsFunc (aleph1In M.carrier) (powersetIn M.carrier ZFSet.omega) Y :=
    ⟨fun z hz ↦ by
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hYf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, infs_sub hy⟩, hYf.2⟩
  refine hno h hh ⟨X, hX, Y, hY, Q.family.isFreeSequenceOn hXf hYf (fun ξ hξ ↦ ?_) fun η hη ↦
    ⟨x η, (hgz hη).2.1, fun ξ hξ ↦ ⟨fun hs ↦ ?_, fun hs ↦ ?_⟩⟩⟩
  · rw [hXA ξ hξ, hYa ξ hξ]
    exact (hgI hξ).2.2.2.2.1
  · have hmem := (Q.mem_tab.mp (hgI hη).2.2.2.1).2
    rw [hYa ξ hξ]
    rcases (isOrdinal_aleph1In.mem hξ).mem_trichotomous (isOrdinal_aleph1In.mem hη) with
      h | rfl | h
    · exact Q.family.mem_of_almost (hgz hη).2.1 hmem (infs_sub (hgz hξ).1.1)
        ((hgE' hη h).1.trans (hgI hξ).2.1 (infs_omega (hgz hη).1.1))
    · exact hmem
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
  · rw [hXA ξ hξ]
    exact (Q.mem_tab.mp (hgE' hξ hs).2).2

end Points

end TopologyByExample.SymmetricSystems
