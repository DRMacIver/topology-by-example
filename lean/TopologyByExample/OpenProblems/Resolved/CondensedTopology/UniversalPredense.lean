/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Definability.InductiveClosure
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Choice

/-!
# Absoluteness of dense stems for Hechler forcing

Close the stems of conditions in a dense set under adjoining a stem whenever
arbitrarily large one-step extensions belong to the set. A missing stem
would allow a single bound function to block every extension reaching the
dense set. Thus all stems belong to this inductive closure. Induction on
the derivations works also for bound functions outside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

variable {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
  {t s ψ φ H : ZFSet.{u}}

private theorem mem_of_extends (ht : t ∈ natSeqs) (hs : s ∈ natSeqs) (h : HLe s φ t ψ)
    (hH : ∀ r ∈ natSeqs, ∀ k ∈ ZFSet.omega, apply ψ r ⊆ k → snoc r k ∈ H → r ∈ H)
    (hm : s ∈ H) : t ∈ H := by
  induction hs using finSeqs_induction with
  | h0 =>
    have he : t = ∅ := h.1.antisymm (ZFSet.empty_subset _)
    exact he.symm ▸ hm
  | hs r hr k hk ih =>
    rcases (subset_snoc_iff ht hr hk).mp h.1 with he | htr
    · exact he.symm ▸ hm
    have hrm := hH r hr k hk (h.2.2 r hr k hk htr (fun _ h ↦ h)) hm
    exact ih ⟨htr, h.2.1, fun v hv j hj htv hvj ↦
      h.2.2 v hv j hj htv (hvj.trans (subset_snoc _ _))⟩ hrm

/-- If the stems in S are reachable from every condition in the model,
they are reachable from conditions with arbitrary external bound functions. -/
theorem dense_stems_absolute {S : ZFSet.{u}} (hS : S ∈ W)
    (hd : ∀ t ∈ natSeqs, ∀ ψ ∈ funsIn W natSeqs ZFSet.omega,
      ∃ s ∈ natSeqs, s ∈ S ∧ HLe s ψ t ψ)
    (ht : t ∈ natSeqs) (hφ : ZFSet.IsFunc natSeqs ZFSet.omega φ) :
    ∃ s ∈ natSeqs, s ∈ S ∧ HLe s φ t φ := by
  let R (C u : ZFSet.{u}) := u ∈ S ∨
    ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ⊆ k ∧ snoc u k ∈ C
  have hR : Definable2 W R := by unfold R snoc; zfdef
  obtain ⟨H, hH⟩ := inductiveClosure natSeqs_mem hR
  have hB : ∀ u ∈ natSeqs, ∃ n ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, n ⊆ k → snoc u k ∈ H → u ∈ H := by
    intro u hu
    by_contra! hn
    have hmem := hH.step H hH.mem (fun _ h ↦ h) u hu
      (.inr fun n hn' ↦ let ⟨k, hk, hnk, hmk, _⟩ := hn n hn';
        ⟨k, hk, hnk, hmk⟩)
    obtain ⟨-, -, -, -, h⟩ := hn _ ZFSet.omega_zero
    exact h hmem
  have hm := hH.mem
  obtain ⟨ψ, hψ, hf, h⟩ := exists_selector_of_definable (M := W) natSeqs_mem omega_mem
    (P := fun u n ↦ ∀ k ∈ ZFSet.omega, n ⊆ k → snoc u k ∈ H → u ∈ H)
    (by unfold snoc; zfdef) hB
  obtain ⟨s, hs, hS', he⟩ := hd t ht ψ ((mem_funsIn natSeqs_mem omega_mem).mpr ⟨hψ, hf⟩)
  have htH := mem_of_extends ht hs he h (hH.step H hm (fun _ h ↦ h) s hs (.inl hS'))
  refine hH.ind (fun u ↦ ∃ s ∈ natSeqs, s ∈ S ∧ HLe s φ u φ) ?_ t htH
  intro C _ _ ih u hu hr
  rcases hr with h | h
  · exact ⟨u, hu, h, .refl⟩
  obtain ⟨k, hk, hnk, hmk⟩ := h _ (apply_mem_codomain hφ hu)
  obtain ⟨s, hs, hm, he⟩ := ih _ hmk
  exact ⟨s, hs, hm, he.trans (.step hu hk hnk) hs (snoc_mem_finSeqs hu hk)⟩

variable {O R e O' R' e' D : ZFSet.{u}}

private theorem bound_up (hWV : W ⊆ V) (hφ : φ ∈ funsIn W natSeqs ZFSet.omega) :
    φ ∈ funsIn V natSeqs ZFSet.omega :=
  let ⟨hm, hf⟩ := (mem_funsIn natSeqs_mem omega_mem).mp hφ
  (mem_funsIn natSeqs_mem omega_mem).mpr ⟨hWV hm, hf⟩

/-- Predensity persists when Hechler forcing is recomputed in a larger
transitive model. The two copies may have different underlying sets. -/
theorem IsCopy.predense_up (h : IsCopy W R O e) (h' : IsCopy V R' O' e')
    (hWV : W ⊆ V) (hp : IsPre O R) (ho : O ∈ W) (he : e ∈ W)
    (hD : D ∈ W) (hd : ∀ ξ ∈ O, ∃ η ∈ D, ZFSet.pair η ξ ∈ R)
    (ξ' : ZFSet.{u}) (hξ' : ξ' ∈ O') :
    ∃ ζ' ∈ O', ZFSet.pair ζ' ξ' ∈ R' ∧ ∃ η ∈ D, η ∈ O ∧
      ∃ s ∈ natSeqs, ∃ φ ∈ funsIn W natSeqs ZFSet.omega, ZFSet.pair η (ZFSet.pair s φ) ∈ e ∧
        ∃ η' ∈ O', ZFSet.pair η' (ZFSet.pair s φ) ∈ e' ∧ ZFSet.pair ζ' η' ∈ R' := by
  have hf := funsIn_mem (M := W) natSeqs_mem omega_mem
  let S := ZFSet.sep (fun s ↦ ∃ η ∈ D, η ∈ O ∧ ∃ φ ∈ funsIn W natSeqs ZFSet.omega,
    ZFSet.pair η (ZFSet.pair s φ) ∈ e) natSeqs
  have hS : S ∈ W := sep_mem_of_definable (by zfdef) natSeqs_mem
  have hreach : ∀ t ∈ natSeqs, ∀ ψ ∈ funsIn W natSeqs ZFSet.omega,
      ∃ s ∈ natSeqs, s ∈ S ∧ HLe s ψ t ψ := by
    intro t ht ψ hψ
    obtain ⟨ξ, hξ, hc⟩ := h.surj t ht ψ hψ
    obtain ⟨η, hη, hle⟩ := hd ξ hξ
    obtain ⟨s, hs, φ, hφ, hc'⟩ := h.total η (hp.left hle)
    have hh := (h.le_iff η (hp.left hle) ξ hξ s hs t ht φ hφ ψ hψ hc' hc).mp hle
    exact ⟨s, hs, ZFSet.mem_sep.mpr ⟨hs, η, hη, hp.left hle, φ, hφ, hc'⟩,
      hh.1, fun _ _ _ hx ↦ hx, hh.2.2⟩
  obtain ⟨t, ht, ψ, hψ, hc⟩ := h'.total ξ' hξ'
  obtain ⟨s, hs, hmem, hh⟩ := dense_stems_absolute hS hreach ht
    ((mem_funsIn natSeqs_mem omega_mem).mp hψ).2
  obtain ⟨-, η, hη, hηO, φ, hφ, hηe⟩ := ZFSet.mem_sep.mp hmem
  have hφ' := bound_up hWV hφ
  obtain ⟨η', hη', hηe'⟩ := h'.surj s hs φ hφ'
  obtain ⟨χ, hχ, hu⟩ := exists_upper hψ hφ'
  obtain ⟨ζ', hζ', hζe'⟩ := h'.surj s hs χ hχ
  exact ⟨ζ', hζ',
    (h'.le_iff ζ' hζ' ξ' hξ' s hs t ht χ hχ ψ hψ hζe' hc).mpr
      ⟨hh.1, fun u hu' ↦ (hu u hu').1, hh.2.2⟩, η, hη, hηO, s, hs, φ, hφ, hηe, η', hη', hηe',
    (h'.le_iff ζ' hζ' η' hη' s hs s hs χ hχ φ hφ' hζe' hηe').mpr
      (.of_values fun u hu' ↦ (hu u hu').2)⟩

/-- Restrict a Hechler filter by matching the actual conditions in two
copies of the forcing. -/
@[expose] noncomputable def earlierFilter (W : Set ZFSet.{u}) [TransitiveModel W]
    (O e e' g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ ↦ ∃ s ∈ natSeqs, ∃ φ ∈ funsIn W natSeqs ZFSet.omega,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧ ∃ ξ' ∈ g, ZFSet.pair ξ' (ZFSet.pair s φ) ∈ e') O

variable {g ξ ξ' : ZFSet.{u}}

theorem earlierFilter_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    (hWN : W ⊆ N) (ho : O ∈ W) (he : e ∈ W) (he' : e' ∈ N) (hg : g ∈ N) :
    earlierFilter W O e e' g ∈ N := by
  have heN := hWN he
  have hf := hWN (funsIn_mem natSeqs_mem omega_mem)
  have hs := natSeqs_mem (V := N)
  exact sep_mem_of_definable (by zfdef) (hWN ho)

/-- Membership in the restricted filter agrees with membership in the
original filter for any two codes naming the same old condition. -/
theorem IsCopy.mem_earlierFilter (h : IsCopy W R O e) (h' : IsCopy V R' O' e')
    (hWV : W ⊆ V) (hg : IsGenericSet V O' R' g) (hξ : ξ ∈ O) (hξ' : ξ' ∈ O')
    (hs : s ∈ natSeqs) (hφ : φ ∈ funsIn W natSeqs ZFSet.omega)
    (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) (hc' : ZFSet.pair ξ' (ZFSet.pair s φ) ∈ e') :
    ξ ∈ earlierFilter W O e e' g ↔ ξ' ∈ g := by
  constructor
  · intro hm
    obtain ⟨-, t, ht, ψ, hψ, hd, η', hη', hd'⟩ := ZFSet.mem_sep.mp hm
    exact hg.up η' hη' ξ' ((h'.le_iff η' (hg.sub hη') ξ' hξ' t ht s hs ψ
      (bound_up hWV hψ) φ (bound_up hWV hφ) hd' hc').mpr
        ((h.le_iff ξ hξ ξ hξ t ht s hs ψ hψ φ hφ hd hc).mp (h.refl hξ)))
  exact fun h' ↦ ZFSet.mem_sep.mpr ⟨hξ, s, hs, φ, hφ, hc, ξ', h', hc'⟩

private theorem exists_max_bound (hφ : φ ∈ funsIn W natSeqs ZFSet.omega)
    (hψ : ψ ∈ funsIn W natSeqs ZFSet.omega) :
    ∃ χ ∈ funsIn W natSeqs ZFSet.omega, ∀ u ∈ natSeqs,
      apply φ u ⊆ apply χ u ∧ apply ψ u ⊆ apply χ u ∧
        (apply χ u = apply φ u ∨ apply χ u = apply ψ u) := by
  obtain ⟨hφM, hφf⟩ := (mem_funsIn natSeqs_mem omega_mem).mp hφ
  obtain ⟨hψM, hψf⟩ := (mem_funsIn natSeqs_mem omega_mem).mp hψ
  obtain ⟨χ, hχ, hf, hv⟩ := exists_selector_of_definable (M := W) natSeqs_mem omega_mem
    (P := fun u n ↦ apply φ u ⊆ n ∧ apply ψ u ⊆ n ∧ (n = apply φ u ∨ n = apply ψ u))
    (by zfdef) fun u hu ↦ by
      have h1 := apply_mem_codomain hφf hu
      have h2 := apply_mem_codomain hψf hu
      rcases (isOrdinal_omega.mem h1).subset_total (isOrdinal_omega.mem h2) with h | h
      · exact ⟨_, h2, h, fun _ h ↦ h, .inr rfl⟩
      exact ⟨_, h1, fun _ h ↦ h, h, .inl rfl⟩
  exact ⟨χ, (mem_funsIn natSeqs_mem omega_mem).mpr ⟨hχ, hf⟩, hv⟩

/-- A Hechler-generic filter restricts to a generic filter for the Hechler
forcing of any smaller transitive model. Neither the ordinals coding the
conditions nor the cardinals of the models need agree. -/
theorem IsCopy.generic_earlierFilter (h : IsCopy W R O e) (h' : IsCopy V R' O' e')
    (hWV : W ⊆ V) (hp : IsPre O R) (hp' : IsPre O' R') (ho : O ∈ W)
    (he : e ∈ W) (ho' : O' ∈ V) (hr' : R' ∈ V) (he' : e' ∈ V)
    (hg : IsGenericSet V O' R' g) :
    IsGenericSet W O R (earlierFilter W O e e' g) := by
  have lift (ξ) (hξ : ξ ∈ O) (s) (hs : s ∈ natSeqs) (φ) (hφ : φ ∈ funsIn W natSeqs ZFSet.omega)
      (hc : ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) (ξ') (hξ' : ξ' ∈ g)
      (hle : ∀ t ∈ natSeqs, ∀ ψ ∈ funsIn V natSeqs ZFSet.omega,
        ZFSet.pair ξ' (ZFSet.pair t ψ) ∈ e' →
        HLe t ψ s φ) : ξ ∈ earlierFilter W O e e' g := by
    have hφ' := bound_up hWV hφ
    obtain ⟨η', hη', hηe'⟩ := h'.surj s hs φ hφ'
    obtain ⟨t, ht, ψ, hψ, hξe'⟩ := h'.total ξ' (hg.sub hξ')
    exact (h.mem_earlierFilter h' hWV hg hξ hη' hs hφ hc hηe').mpr (hg.up ξ' hξ' η'
      ((h'.le_iff ξ' (hg.sub hξ') η' hη' t ht s hs ψ hψ φ hφ' hξe' hηe').mpr
        (hle t ht ψ hψ hξe')))
  refine ⟨ZFSet.sep_subset, ?_, ?_, ?_, ?_⟩
  · obtain ⟨φ, hφ, h0, hc⟩ := h.zero
    refine lift _ hp.zero _ empty_mem_finSeqs_omega _ hφ hc _ hg.zero fun _ _ _ _ _ ↦
      ⟨ZFSet.empty_subset _, fun u hu ↦ ?_, fun u hu _ _ _ _ ↦ ?_⟩
    all_goals rw [h0 u hu]; exact ZFSet.empty_subset _
  · intro ξ hξ η hle
    obtain ⟨hξO, s, hs, φ, hφ, hξe, ξ', hξ', hξe'⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨r, hr, χ, hχ, hηe⟩ := h.total η (hp.right hle)
    refine lift _ (hp.right hle) _ hr _ hχ hηe _ hξ' fun t ht ψ hψ hξe'' ↦ ?_
    have h1 := (h'.le_iff ξ' (hg.sub hξ') ξ' (hg.sub hξ') t ht s hs ψ hψ φ
      (bound_up hWV hφ) hξe'' hξe').mp (hp'.refl ξ' (hg.sub hξ'))
    exact h1.trans ((h.le_iff ξ hξO η (hp.right hle) s hs r hr φ hφ χ hχ hξe hηe).mp hle) ht hs
  · intro ξ hξ η hη
    obtain ⟨hξO, s, hs, φ, hφ, hξe, ξ', hξ', hξe'⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨hηO, t, ht, ψ, hψ, hηe, η', hη', hηe'⟩ := ZFSet.mem_sep.mp hη
    obtain ⟨ζ', hζ', h1, h2⟩ := hg.dir ξ' hξ' η' hη'
    obtain ⟨r, hr, χ, hχ, hζe'⟩ := h'.total ζ' (hg.sub hζ')
    have h3 := (h'.le_iff ζ' (hg.sub hζ') ξ' (hg.sub hξ') r hr s hs χ hχ φ
      (bound_up hWV hφ) hζe' hξe').mp h1
    have h4 := (h'.le_iff ζ' (hg.sub hζ') η' (hg.sub hη') r hr t ht χ hχ ψ
      (bound_up hWV hψ) hζe' hηe').mp h2
    obtain ⟨θ, hθ, hmax⟩ := exists_max_bound hφ hψ
    obtain ⟨ζ, hζ, hζe⟩ := h.surj r hr θ hθ
    refine ⟨ζ, lift _ hζ _ hr _ hθ hζe _ hζ' ?_,
      (h.le_iff ζ hζ ξ hξO r hr s hs θ hθ φ hφ hζe hξe).mpr
        ⟨h3.1, fun u hu ↦ (hmax u hu).1, h3.2.2⟩,
      (h.le_iff ζ hζ η hηO r hr t ht θ hθ ψ hψ hζe hηe).mpr
        ⟨h4.1, fun u hu ↦ (hmax u hu).2.1, h4.2.2⟩⟩
    intro r' hr' χ' hχ' hc
    have h5 := (h'.le_iff ζ' (hg.sub hζ') ζ' (hg.sub hζ') r' hr' r hr χ' hχ' χ hχ
      hc hζe').mp (hp'.refl _ (hg.sub hζ'))
    refine h5.trans (.of_values fun u hu ↦ ?_) hr' hr
    rcases (hmax u hu).2.2 with h | h
    · rw [h]; exact h3.2.1 u hu
    rw [h]; exact h4.2.1 u hu
  · intro D hD hd
    have hDV := hWV hD
    have heV := hWV he
    have hoV := hWV ho
    have hf := hWV (funsIn_mem natSeqs_mem omega_mem)
    have hs := natSeqs_mem (V := V)
    have hX : ZFSet.sep (fun ζ' ↦ ∃ η ∈ D, η ∈ O ∧
        ∃ s ∈ natSeqs, ∃ φ ∈ funsIn W natSeqs ZFSet.omega, ZFSet.pair η (ZFSet.pair s φ) ∈ e ∧
          ∃ η' ∈ O', ZFSet.pair η' (ZFSet.pair s φ) ∈ e' ∧ ZFSet.pair ζ' η' ∈ R') O' ∈ V :=
      sep_mem_of_definable (by zfdef) ho'
    obtain ⟨ζ', hζ', hx⟩ := hg.meets _ hX fun ξ' hξ' ↦ by
      obtain ⟨ζ', hζ', hle, hm⟩ := h.predense_up h' hWV hp ho he hD hd ξ' hξ'
      exact ⟨ζ', ZFSet.mem_sep.mpr ⟨hζ', hm⟩, hle⟩
    obtain ⟨-, η, hη, hηO, s, hs, φ, hφ, hc, η', -, hc', hle⟩ := ZFSet.mem_sep.mp hx
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hηO, s, hs, φ, hφ, hc, η', hg.up ζ' hζ' η' hle, hc'⟩, hη⟩

end TopologyByExample.Forcing.Hechler
