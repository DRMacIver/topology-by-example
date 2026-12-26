/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MapStep
import Mathlib.Tactic

/-!
# Extension problems on limits

Consider a sequence of maps `a n` from a set to the space of real sequences, where each map
factors through the next one. Assume that partial maps to `M` which factor through `a n` have
approximate extensions which factor through `a (n + 1)`. Then `M` is an absolute extensor for the
range of the product of all the maps `a n`, if that range is closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.MapFactor

open QagtPartQ1 NbhdExtensor

/-- The first coordinates of a sequence of points. -/
def trunc (n : ℕ) (w : ℕ → Seq) : ℕ → Seq := fun k ↦ if k ≤ n then w k else 0

theorem continuous_trunc (n : ℕ) : Continuous (trunc n) := by
  refine continuous_pi fun k ↦ ?_
  unfold trunc
  split_ifs
  · exact continuous_apply k
  · exact continuous_const

theorem tendsto_trunc (w : ℕ → Seq) :
    Tendsto (fun p : ℕ × (ℕ → Seq) ↦ trunc p.1 p.2) (atTop ×ˢ 𝓝 w) (𝓝 w) := by
  refine tendsto_pi_nhds.2 fun k ↦ ?_
  have h1 : Tendsto (fun p : ℕ × (ℕ → Seq) ↦ p.2 k) (atTop ×ˢ 𝓝 w) (𝓝 (w k)) :=
    ((continuous_apply k).tendsto w).comp tendsto_snd
  refine h1.congr' ?_
  filter_upwards [tendsto_fst.eventually (eventually_ge_atTop k)] with p hp
  exact (ite_eq_left hp).symm

/-- On a compact set the points are close to their truncations. -/
theorem exists_trunc {C : Set (ℕ → Seq)} (hC : IsCompact C) {Q : Set ((ℕ → Seq) × (ℕ → Seq))}
    (hQ : ∀ w ∈ C, Q ∈ 𝓝 (w, w)) : ∃ n, ∀ w ∈ C, (w, trunc n w) ∈ Q := by
  refine Eventually.exists (f := atTop) (hC.induction_on
    (p := fun s ↦ ∀ᶠ n in atTop, ∀ w ∈ s, (w, trunc n w) ∈ Q) ?_ ?_ ?_ fun w hw ↦ ?_)
  · simp
  · exact fun s t hst h ↦ h.mono fun n hn w hw ↦ hn w (hst hw)
  · exact fun s t hs ht ↦ (hs.and ht).mono fun n hn w hw ↦ hw.elim (hn.1 w) (hn.2 w)
  · have h1 : Tendsto (fun p : ℕ × (ℕ → Seq) ↦ (p.2, trunc p.1 p.2)) (atTop ×ˢ 𝓝 w)
        (𝓝 (w, w)) := by
      rw [nhds_prod_eq]
      exact tendsto_snd.prodMk (tendsto_trunc w)
    obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.1 (h1 (hQ w hw))
    refine ⟨t, mem_nhdsWithin_of_mem_nhds ht, ?_⟩
    filter_upwards [hs] with n hn w' hw' using hst (mk_mem_prod hn hw')

/-- An absolute extensor for the limit. -/
public theorem isAbsExtensor_limit {S M : Type} [MetricSpace M] [CompactSpace M] [Nonempty M]
    (hM : NbhdExt M) {a : ℕ → S → Seq} (hS : IsCompact (range fun x n ↦ a n x))
    (hπ : ∀ n, ∃ π : Seq → Seq, Continuous π ∧ ∀ x, a n x = π (a (n + 1) x))
    (h : ∀ (n : ℕ) (C : Set Seq) (φ : Seq → M), IsClosed C → ContinuousOn φ C → ∀ ε : ℝ, 0 < ε →
      ∃ g : Seq → M, ContinuousOn g (range (a (n + 1))) ∧
        ∀ x, a n x ∈ C → dist (g (a (n + 1) x)) (φ (a n x)) < ε) :
    IsAbsExtensor (range fun x n ↦ a n x) M := by
  classical
  -- the truncation at `n` factors through `a n`
  have hσ : ∀ n, ∃ σ : Seq → ℕ → Seq, Continuous σ ∧ ∀ x, σ (a n x) = trunc n fun k ↦ a k x := by
    have h1 : ∀ n k, k ≤ n → ∃ π : Seq → Seq, Continuous π ∧ ∀ x, a k x = π (a n x) := by
      intro n k hkn
      induction n, hkn using Nat.le_induction with
      | base => exact ⟨id, continuous_id, fun _ ↦ rfl⟩
      | succ n _ ih =>
        obtain ⟨π, hπ1, hπ2⟩ := ih
        obtain ⟨π', hπ1', hπ2'⟩ := hπ n
        exact ⟨π ∘ π', hπ1.comp hπ1', fun x ↦ (hπ2 x).trans (congrArg π (hπ2' x))⟩
    intro n
    have h2 : ∀ k, ∃ π : Seq → Seq, Continuous π ∧ ∀ x, trunc n (fun k ↦ a k x) k = π (a n x) := by
      intro k
      by_cases hk : k ≤ n
      · obtain ⟨π, hπ1, hπ2⟩ := h1 n k hk
        exact ⟨π, hπ1, fun x ↦ (ite_eq_left hk).trans (hπ2 x)⟩
      · exact ⟨fun _ ↦ 0, continuous_const, fun x ↦ ite_eq_right hk⟩
    choose π hπ1 hπ2 using h2
    exact ⟨fun u k ↦ π k u, continuous_pi hπ1, fun x ↦ funext fun k ↦ (hπ2 k x).symm⟩
  let Z : Set (ℕ → Seq) := range fun x n ↦ a n x
  have : CompactSpace Z := isCompact_iff_compactSpace.1 hS
  intro F hF f hf
  obtain ⟨δ, hδ, hext⟩ := exists_extension_of_close hM
  let φ : Z → M := fun z ↦ if hz : z ∈ F then f ⟨z, hz⟩ else Classical.arbitrary M
  have hφ : ∀ z : F, φ z = f z := fun z ↦ dite_eq_left z.property
  have hφF : ContinuousOn φ F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ
  -- extend to the space of all sequences of points
  let C : Set (ℕ → Seq) := Subtype.val '' F
  have hC : IsCompact C := hF.isCompact.image continuous_subtypeVal
  let φ₁ : (ℕ → Seq) → M := fun w ↦ if hw : w ∈ Z then φ ⟨w, hw⟩ else Classical.arbitrary M
  have hφ₁ : ∀ z : Z, φ₁ z = φ z := fun z ↦ dite_eq_left z.property
  have hφ₁C : ContinuousOn φ₁ C := by
    have h1 : IsInducing (Subtype.val : Z → ℕ → Seq) := IsInducing.subtypeVal
    refine (h1.continuousOn_image_iff).2 (hφF.congr fun z _ ↦ hφ₁ z)
  obtain ⟨O, ψ, hO, hCO, hψ, hψφ⟩ := hM _ C φ₁ hC.isClosed hφ₁C
  obtain ⟨V, hV, hCV, hVO⟩ := normal_exists_closure_subset hC.isClosed hO hCO
  obtain ⟨n, hn⟩ := exists_trunc hC
    (Q := {p | p.2 ∈ closure V ∧ dist (ψ p.1) (ψ p.2) < δ / 2}) fun w hw ↦ by
      have h1 : ContinuousAt ψ w := hψ.continuousAt (hO.mem_nhds (hCO hw))
      have h2 : ContinuousAt (fun p : (ℕ → Seq) × (ℕ → Seq) ↦ dist (ψ p.1) (ψ p.2)) (w, w) :=
        Tendsto.dist (ContinuousAt.comp (f := Prod.fst) h1 continuousAt_fst)
          (ContinuousAt.comp (f := Prod.snd) h1 continuousAt_snd)
      have h3 : ∀ᶠ p : (ℕ → Seq) × (ℕ → Seq) in 𝓝 (w, w), p.2 ∈ V :=
        continuousAt_snd.eventually (hV.mem_nhds (hCV hw))
      have h4 := h2.eventually_lt_const (u := δ / 2) (by
        change dist (ψ w) (ψ w) < _
        rw [dist_self]
        exact half_pos hδ)
      filter_upwards [h3, h4] with p hp hp' using ⟨subset_closure hp, hp'⟩
  obtain ⟨σ, hσ, hσa⟩ := hσ n
  obtain ⟨g, hg, hga⟩ := h n (σ ⁻¹' closure V) (ψ ∘ σ) (isClosed_closure.preimage hσ)
    (hψ.comp hσ.continuousOn fun u hu ↦ hVO hu) (δ / 2) (half_pos hδ)
  obtain ⟨G, hG, hGφ⟩ := hext Z F φ (fun z ↦ g (z.val (n + 1))) hF hφF
    (hg.comp_continuous ((continuous_apply (n + 1)).comp continuous_subtypeVal) (by
      rintro ⟨_, x, rfl⟩
      exact mem_range_self x)) (by
    rintro ⟨_, x, rfl⟩ hz
    have h1 := hn _ (mem_image_of_mem _ hz)
    have h2 : dist (g (a (n + 1) x)) (ψ (σ (a n x))) < δ / 2 := hga x (by
      change σ (a n x) ∈ closure V
      rw [hσa]
      exact h1.1)
    rw [hσa] at h2
    have h3 : ψ (fun k ↦ a k x) = φ ⟨_, x, rfl⟩ :=
      (hψφ (mem_image_of_mem _ hz)).trans (hφ₁ ⟨_, x, rfl⟩)
    rw [← h3]
    calc _ ≤ _ := dist_triangle_right _ _ (ψ (trunc n fun k ↦ a k x))
      _ < δ := by linarith [h1.2])
  exact ⟨G, hG, fun z ↦ (hGφ z.property).trans (hφ z)⟩

end TopologyByExample.OpenProblems.Resolved.MapFactor
