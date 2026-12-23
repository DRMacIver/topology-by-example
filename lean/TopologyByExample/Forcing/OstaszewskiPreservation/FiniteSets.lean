/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiPreservation.Escape
public import TopologyByExample.Forcing.OstaszewskiModels.Width
import Mathlib.Data.Set.Card
import Mathlib.Order.Filter.Ultrafilter.Basic
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.OstaszewskiModels.Ground
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Finite sets which meet compact sets

Let a dense system of neighbourhoods be given on `ω₁`, and for each `β < ω₁` a compact set `V β`.
We show that it is impossible that above each `γ < ω₁` there is a set of at most `k` points which
meets all but countably many of the sets `V β`. The proof is by induction on `k`: a limit along a
suitable ultrafilter reduces the number of points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel Runs CanjarIteration Set

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T V : ZFSet.{u}}

/-- Above each countable ordinal there is a set of at most `k` points which meets all but countably
many rows of `V`. -/
@[expose] def Hits (N : Set ZFSet.{u}) [TransitiveModel N] (V : ZFSet.{u}) (k : ℕ) : Prop :=
  ∀ γ ∈ aleph1In N, ∃ G ∈ b3FinSubsetsIn N (aleph1In N), (∀ x ∈ G, x ∉ γ) ∧
    {x | x ∈ G}.encard ≤ k ∧ ∃ b ∈ aleph1In N, ∀ β ∈ aleph1In N, β ∉ b → ∃ x ∈ G,
      ZFSet.pair β x ∈ V

theorem not_hits_zero : ¬ Hits N V 0 := fun h ↦ by
  obtain ⟨G, -, -, hG, b, hb, h⟩ := h ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨x, hx, -⟩ := h b hb (ZFSet.mem_irrefl b)
  rw [Nat.cast_zero, nonpos_iff_eq_zero, encard_eq_zero] at hG
  exact (hG ▸ hx : x ∈ (∅ : Set ZFSet.{u}))

/-- There is an ultrafilter which contains the set of `α ∈ [γ, δ)` with `f α ∉ K`, for each
compact set `K`. -/
private theorem exists_ultrafilter {f γ δ : ZFSet.{u}}
    (h : ∀ s ∈ b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega),
      ∃ α ∈ δ, α ∉ γ ∧ ¬ Cov N T s (apply f α)) :
    ∃ u : Ultrafilter ZFSet.{u}, ∀ K, Cpt N T K → ∀ᶠ α in u, α ∈ δ ∧ α ∉ γ ∧ apply f α ∉ K := by
  let E := b3FinSubsetsIn N (ZFSet.prod (aleph1In N) ZFSet.omega.{u})
  have hE := isFins_b3FinSubsetsIn (prod_mem (aleph1In_mem (M := N)) omega_mem)
  let D (s : {s // s ∈ E}) : Set ZFSet.{u} := {α | α ∈ δ ∧ α ∉ γ ∧ ¬ Cov N T s.val (apply f α)}
  have hdir : Directed (· ≥ ·) fun s ↦ Filter.principal (D s) := fun s t ↦ by
    have hsf := (hE _).mp s.property
    have htf := (hE _).mp t.property
    refine ⟨⟨s.val ∪ t.val, (hE _).mpr ⟨fun p hp ↦ (ZFSet.mem_union.mp hp).elim (hsf.1 ·) (htf.1 ·),
      (hsf.2.union htf.2).subset fun p hp ↦ ZFSet.mem_union.mp hp⟩⟩, ?_, ?_⟩ <;>
    refine Filter.principal_mono.mpr fun α ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁, h₂, fun ⟨a, ha, n, hn, hp, hx⟩ ↦
      h₃ ⟨a, ha, n, hn, ZFSet.mem_union.mpr ?_, hx⟩⟩
    exacts [.inl hp, .inr hp]
  have : Nonempty {s // s ∈ E} := ⟨∅, (hE _).mpr ⟨ZFSet.empty_subset _, by simp⟩⟩
  let l := ⨅ s, Filter.principal (D s)
  have hne : l.NeBot :=
    (Filter.iInf_neBot_iff_of_directed hdir).mpr fun s ↦ Filter.principal_neBot_iff.mpr 
      (h s.val s.property)
  refine ⟨Ultrafilter.of l, fun K hK ↦ ?_⟩
  obtain ⟨s, hs, hKs⟩ := hK.exists_cov
  have h₁ : D ⟨s, hs⟩ ∈ Ultrafilter.of l :=
    Ultrafilter.of_le _ (Filter.mem_iInf_of_mem ⟨s, hs⟩ (Filter.mem_principal_self _))
  exact Filter.mem_of_superset h₁ fun α hα ↦ ⟨hα.1, hα.2.1, fun h ↦ hα.2.2 (hKs _ h)⟩

/-- There are at most `k` points each neighbourhood of which meets `F α` for almost all `α`, if the
sets `F α` have at most `k` elements. -/
private theorem encard_limits_le (h : IsDenseSystemIn N T) (u : Ultrafilter ZFSet.{u})
    {F : ZFSet.{u} → Set ZFSet.{u}} {k : ℕ} (hF : ∀ᶠ α in u, (F α).encard ≤ k) :
    {z | z ∈ aleph1In N ∧ ∀ n : ℕ, ∀ᶠ α in u, ∃ y ∈ F α, Nb T z (zfNat n) y}.encard ≤ k := by
  classical
  by_contra! hlt
  obtain ⟨t, ht, htk⟩ := exists_subset_encard_eq (Order.add_one_le_of_lt hlt)
  have htf : t.Finite := finite_of_encard_eq_coe (k := k + 1) (by rw [htk]; norm_cast)
  have hsep (p : ZFSet.{u} × ZFSet.{u}) : ∃ n : ℕ, p.1 ∈ aleph1In N → p.2 ∈ aleph1In N →
      p.1 ≠ p.2 → ∀ x, Nb T p.1 (zfNat n) x → ¬ Nb T p.2 (zfNat n) x := by
    by_cases hp : p.1 ∈ aleph1In N ∧ p.2 ∈ aleph1In N ∧ p.1 ≠ p.2
    · obtain ⟨n, hn⟩ := h.nb_separate hp.1 hp.2.1 hp.2.2
      exact ⟨n, fun _ _ _ ↦ hn⟩
    · exact ⟨0, fun h₁ h₂ h₃ ↦ (hp ⟨h₁, h₂, h₃⟩).elim⟩
  choose m hm using hsep
  obtain ⟨n, hn⟩ := ((htf.prod htf).image m).bddAbove
  have hall : ∀ᶠ α in u, ∀ z ∈ t, ∃ y ∈ F α, Nb T z (zfNat n) y :=
    (Filter.eventually_all_finite htf).mpr fun z hz ↦ (ht hz).2 n
  obtain ⟨α, hα, hαF⟩ := (hall.and hF).exists
  choose! g hg hgn using hα
  have hle : t.encard ≤ (F α).encard := encard_le_encard_of_injOn hg fun z hz z' hz' he ↦ by
    by_contra hne
    have hp : m (z, z') ≤ n := hn ⟨(z, z'), ⟨hz, hz'⟩, rfl⟩
    exact hm (z, z') (ht hz).1 (ht hz').1 hne (g z) (h.nb_anti hp (hgn z hz))
      (he ▸ h.nb_anti hp (hgn z' hz'))
  rw [htk] at hle
  exact absurd (hle.trans hαF) (by norm_cast; omega)

/-- The number of points can be reduced. -/
private theorem Hits.pred (h : IsDenseSystemIn N T) (hTN : T ∈ N) (hV : V ∈ N)
    (hVc : ∀ β ∈ aleph1In N, Cpt N T {x | ZFSet.pair β x ∈ V}) {k : ℕ} (hk : Hits N V (k + 1)) :
    Hits N V k := by
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hΦN := b3FinSubsetsIn_mem hW
  have hΦ := isFins_b3FinSubsetsIn hW
  have hEN := b3FinSubsetsIn_mem (prod_mem hw hW)
  have hE := isFins_b3FinSubsetsIn (prod_mem hw hW)
  have hkN : zfNat.{u} (k + 1) ∈ N := trans hw (zfNat_mem_omega _)
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (M := N) (P := fun α G ↦
      (∀ x ∈ G, x ∉ α) ∧ Fits (b3FinSubsetsIn N (ZFSet.prod ZFSet.omega (aleph1In N)))
        (zfNat.{u} (k + 1)) G ∧ ∃ b ∈ aleph1In N, ∀ β ∈ aleph1In N, β ∉ b → ∃ x ∈ G,
          ZFSet.pair β x ∈ V) hW hΦN (by unfold Definable2 Fits; definable_terms) fun α hα ↦ by
    obtain ⟨G, hG, h₁, h₂, h₃⟩ := hk α hα
    obtain ⟨hGW, hGf⟩ := (hΦ G).mp hG
    exact ⟨G, hG, h₁, (fits_iff hE hGW hGf).mpr (by exact_mod_cast h₂), h₃⟩
  have hFi := isFunction_of_isFunc hFf
  have hFm {α : ZFSet.{u}} (hα : α ∈ aleph1In N) :=
    (hΦ _).mp (apply_mem_codomain hFf hα)
  have hFp {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : ZFSet.pair α (apply F α) ∈ F :=
    pair_apply_mem hFi ((dom_eq_of_isFunc hFf).symm ▸ hα)
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun α x ↦
      ∃ G ∈ b3FinSubsetsIn N (aleph1In N), ZFSet.pair α G ∈ F ∧ x ∈ G) hW hW
      (by unfold Definable2; definable_terms) fun α hα ↦ by
    obtain ⟨-, -, b, hb, h⟩ := hFs α hα
    obtain ⟨x, hx, -⟩ := h b hb (ZFSet.mem_irrefl b)
    exact ⟨x, (hFm hα).1 hx, _, apply_mem_codomain hFf hα, hFp hα, hx⟩
  have hfF {α : ZFSet.{u}} (hα : α ∈ aleph1In N) : apply f α ∈ apply F α := by
    obtain ⟨G, -, hG, h⟩ := hfs α hα
    rwa [apply_eq_of_mem hFi hG]
  intro γ hγ
  obtain ⟨δ, hδ, hδs⟩ := h.exists_escape hTN hf hff
    (fun α hα ↦ (hFs α hα).1 _ (hfF hα)) hγ
  have hδW : δ ⊆ aleph1In N := hWo.isTransitive _ hδ
  obtain ⟨u, hu⟩ := exists_ultrafilter hδs
  obtain ⟨b, hb, hbδ⟩ := exists_countable_bound (trans hW hδ) (isCountableIn_of_mem_aleph1In hδ)
    (R := fun α b ↦ ∀ β ∈ aleph1In N, β ∉ b → ∃ G ∈ b3FinSubsetsIn N (aleph1In N),
      ZFSet.pair α G ∈ F ∧ ∃ x ∈ G, ZFSet.pair β x ∈ V) (by unfold Definable2; definable_terms)
    fun α hα ↦ by
      obtain ⟨-, -, b, hb, h⟩ := hFs α (hδW hα)
      exact ⟨b, hb, fun β hβ hβb ↦ ⟨_, apply_mem_codomain hFf (hδW hα), hFp (hδW hα), h β hβ hβb⟩⟩
  have hhit {α β : ZFSet.{u}} (hα : α ∈ δ) (hβ : β ∈ aleph1In N) (hβb : β ∉ b) :
      ∃ x ∈ apply F α, ZFSet.pair β x ∈ V := by
    obtain ⟨b', hb', h⟩ := hbδ α hα
    obtain ⟨G, -, hG, h⟩ := h β hβ fun h ↦ hβb ((hWo.mem hb).isTransitive.mem_trans h hb')
    rwa [apply_eq_of_mem hFi hG]
  have hu₀ : ∀ᶠ α in u, α ∈ δ ∧ α ∉ γ := (hu ∅ ⟨fun _ h ↦ h.elim, fun _ ↦
    ⟨∅, subset_rfl, finite_empty, fun _ h ↦ h.elim⟩⟩).mono fun _ h ↦ ⟨h.1, h.2.1⟩
  -- the limits of the other points
  let L : Set ZFSet.{u} := {z | z ∈ aleph1In N ∧ ∀ n : ℕ, ∀ᶠ α in u,
    ∃ y ∈ {y | y ∈ apply F α ∧ y ≠ apply f α}, Nb T z (zfNat n) y}
  have hL : L.encard ≤ k := encard_limits_le h u (hu₀.mono fun α hα ↦ by
    have hα' := hδW hα.1
    have h₁ := (fits_iff hE (hFm hα').1 (hFm hα').2).mp (hFs α hα').2.1
    have h₂ : insert (apply f α) {y | y ∈ apply F α ∧ y ≠ apply f α} ⊆ {x | x ∈ apply F α} := by
      rintro y (rfl | hy)
      exacts [hfF hα', hy.1]
    have h₃ := (encard_le_encard h₂).trans h₁
    rw [encard_insert_of_notMem fun
      (h : apply f α ∈ apply F α ∧ apply f α ≠ apply f α) ↦ h.2 rfl,
      Nat.cast_add, Nat.cast_one] at h₃
    exact (ENat.add_le_add_iff_right ENat.one_ne_top).mp h₃)
  obtain ⟨G, hG, hGm⟩ := hΦ.exists_eq (finite_of_encard_le_coe hL) fun z hz ↦ hz.1
  refine ⟨G, hG, fun z hz hzγ ↦ ?_, ?_, b, hb, fun β hβ hβb ↦ ?_⟩
  · obtain ⟨α, ⟨hα, hαγ⟩, y, ⟨hy, -⟩, hzy⟩ := (hu₀.and (((hGm z).mp hz).2 0)).exists
    have hα' := hδW hα
    have hyz : y ∈ γ := by
      rcases h.nb_le (zfNat_mem_omega 0) hzy with h' | h'
      exacts [h' ▸ hzγ, (hWo.mem hγ).isTransitive.mem_trans h' hzγ]
    have hyα := (hFs α hα').1 y hy
    rcases (hWo.mem hα').mem_trichotomous (hWo.mem ((hFm hα').1 hy)) with h' | h' | h'
    exacts [hαγ ((hWo.mem hγ).isTransitive.mem_trans h' hyz), hαγ (h' ▸ hyz), hyα h']
  · have : {x | x ∈ G} = L := Set.ext hGm
    rwa [this]
  · by_contra! hno
    have hφ (z : ZFSet.{u}) : ∃ n : ℕ, ZFSet.pair β z ∈ V → ∀ᶠ α in u,
        ¬ ∃ y ∈ {y | y ∈ apply F α ∧ y ≠ apply f α}, Nb T z (zfNat n) y := by
      by_cases hz : ZFSet.pair β z ∈ V
      · by_contra! hall
        refine hno z ((hGm z).mpr ⟨(hVc β hβ).1 z hz, fun n ↦ ?_⟩) hz
        exact (hall n).2
      · exact ⟨0, fun h ↦ (hz h).elim⟩
    choose φ hφ using hφ
    obtain ⟨Z, hZ, hZf, hc⟩ := (hVc β hβ).2 φ
    obtain ⟨α, hα, hα₁, -, hα₂⟩ := (((Filter.eventually_all_finite hZf).mpr
      fun z hz ↦ hφ z (hZ hz)).and (hu _ (hVc β hβ))).exists
    obtain ⟨y, hy, hyV⟩ := hhit hα₁ hβ hβb
    obtain ⟨z, hz, hzy⟩ := hc y hyV
    exact hα z hz ⟨y, ⟨hy, fun he ↦ hα₂ (he ▸ hyV)⟩, hzy⟩

/-- **Small finite sets do not meet almost all members of a sequence of compact sets.** -/
theorem not_hits (h : IsDenseSystemIn N T) (hTN : T ∈ N) (hV : V ∈ N)
    (hVc : ∀ β ∈ aleph1In N, Cpt N T {x | ZFSet.pair β x ∈ V}) (k : ℕ) : ¬ Hits N V k := by
  induction k with
  | zero => exact not_hits_zero
  | succ k ih => exact fun hk ↦ ih (hk.pred h hTN hV hVc)

end TopologyByExample.Forcing.SubOstaszewski
