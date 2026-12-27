/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Core
public import TopologyByExample.Spaces.CubeBeta.Layers.Tests

/-!
# The ordinal closure tests for both layered spaces

Under CH the small domains can be exhausted in ω₁ steps. Closing off
under countably many tests makes the continuous chains detect limits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Recovering a level point by two ordinal tests

At a countable domain use an increasing sequence of finite tests.
At a total domain close off under the countable sets needed to preserve
chosen witnesses for the tests. The resulting joint points lie on a
continuous ω₁-sequence converging to the desired full point.
-/

section

open Filter Set Topology Function Cardinal

namespace Core

open Piece

variable {P : Setup} {A : Set (Core P)} {n : ℤ} {p : Piece P} {t : P.T}

/-- A point approximated at all horizontal and crossing tests. -/
def Reached (A : Set (Core P)) (n : ℤ) (p : Piece P) : Prop :=
  ∀ F : Finset P.B, (F : Set P.B) ⊆ p.dom →
    ∃ y ∈ A, AtRow n p y ∧ y.piece.Match p F

theorem small_reached (ha : Tested A) (hd : p.dom ∈ P.d.family) (h : Reached A n p) :
    node n p ∈ A := by
  obtain ⟨f, hf, he⟩ := exhaust (P.d.small _ hd)
  choose u hu hr hm using fun i ↦ h (f i) (hf i)
  exact ha.seq hu (tendsto_row (Eventually.of_forall hr) fun F hF ↦
    (he _ hF).mono fun i hi ↦ (hm i).down hi)

theorem of_club (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (d : Domains P.B) (hs : d.family ⊆ P.d.family)
    (h : ∀ D : P.d.family, D.val ∈ d.family → node n (cut t D) ∈ A) :
    node n (full t) ∈ A := by
  obtain ⟨D, hd, he⟩ := d.chain (P.size.trans hch)
  let E (i : OmegaOne) : P.d.family := ⟨(D i).val, hs (D i).property⟩
  let u (i : OmegaOne) := node n (cut t (E i))
  refine ha.long (u := u) (fun i ↦ h _ (D i).property) ?_ ?_
  · refine continuous_iff_continuousAt.mpr fun i ↦ ?_
    refine tendsto_nhds.mpr fun U hu hx ↦ ?_
    obtain ⟨F, hf, hk⟩ := (rules hu).hor n (cut t (E i)) hx
    exact (hd i F hf).mono fun j hj ↦ hk (cut t (E j)) (cut_mono _ hj.2) hj.1
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  obtain ⟨F, _, hk⟩ := (rules hu).hor n (full t) hx
  exact (he F).mono fun j hj ↦ hk _ (cut_le t (E j)) hj

theorem full_reached (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (h : Reached A n (full t)) : node n (full t) ∈ A := by
  by_contra hn
  choose y hy hr hm using fun F ↦ h F (subset_univ _)
  choose Q hQ hk using fun F ↦ (hr F).keep (fun he ↦ hn (he ▸ hy F))
  refine hn (of_club hch ha (P.d.refine Q hQ) (fun _ hd ↦ hd.1) ?_)
  intro D hd
  refine small_reached ha D.property fun F hf ↦ ?_
  exact ⟨_, hy F, hk _ D (hd.2 _ hf), (hm F).trans (match_of_le (cut_le t D) hf).symm⟩

theorem reached (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (h : Reached A n p) : node n p ∈ A := by
  rcases p.valid with hd | hd
  · exact small_reached ha hd h
  obtain ⟨t, ht⟩ := choose_full p
  rw [eq_full hd ht] at h ⊢
  exact full_reached hch ha h

theorem of_restrictions (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (h : ∀ D : P.d.family, node n (cut t D) ∈ A) : node n (full t) ∈ A :=
  of_club hch ha P.d Subset.rfl fun D _ ↦ h D

theorem hor_cross (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A) :
    Horizontal Aᶜ ∧ (P.style = .cross → CrossRule Aᶜ) := by
  have h {n : ℤ} {p : Piece P} (hx : node n p ∈ Aᶜ) : ¬Reached A n p :=
    fun hr ↦ hx (reached hch ha hr)
  constructor
  · intro n p hx
    obtain ⟨F, hf⟩ := not_forall.mp (h hx)
    obtain ⟨hF, hn⟩ := not_imp.mp hf
    exact ⟨F, hF, fun q hq hr h' ↦ hn ⟨_, h', .inl ⟨q, hq, rfl⟩, match_of_le hq hr⟩⟩
  intro hs n p hx
  obtain ⟨F, hf⟩ := not_forall.mp (h hx)
  obtain ⟨hF, hn⟩ := not_imp.mp hf
  exact ⟨F, hF, fun y hy hm hc h' ↦ hn ⟨y, h', .inr ⟨hs, hy, hc⟩, hm⟩⟩

theorem fiber_rule (ha : Tested A) (hs : P.style = .fiber) : FiberRule Aᶜ := by
  intro n p hp t ht h
  exact hp (ha.specializes h (specializes_iff_forall_open.mpr fun U hu hx ↦
    (rules hu).fiber hs _ _ hx t ht))

theorem closed_of_top (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (h : TipRule Aᶜ) : IsClosed A :=
  isOpen_compl_iff.mp ⟨(hor_cross hch ha).1, (hor_cross hch ha).2, fiber_rule ha, h⟩

end Core

end

/-! ## Detecting closedness at the top level

For the crossing topology, a missing top point has all sufficiently high
full copies outside the tested set. Their horizontal tests give the
level-dependent guards. Their crossing tests exclude the incompatible
upper points. In the compact fibre topology, failure of a uniform tail
would instead supply an approximating sequence on every small domain.
-/

section

open Filter Set Topology Function Cardinal

namespace Core

open Piece

variable {P : Setup} {A : Set (Core P)} {t : P.T}

theorem copies_eventually (ha : Tested A) (ht : tip t ∉ A) :
    ∀ᶠ m in atTop, node m (full t) ∉ A := by
  by_contra hn
  have hf : ∃ᶠ m in atTop, node m (full t) ∈ A := hn
  obtain ⟨f, hf, hu⟩ := exists_seq_forall_of_frequently hf
  exact ht (ha.seq hu ((copies_tendsto t).comp hf))

theorem top_cross (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (hs : P.style = .cross) : TipRule Aᶜ := by
  intro t ht
  obtain ⟨k, hk⟩ := eventually_atTop.mp (copies_eventually ha ht)
  obtain ⟨hh, hc⟩ := hor_cross hch ha
  obtain ⟨F, _, hv⟩ := hc hs k (full t) (hk _ le_rfl)
  have hguard (m : ℤ) : ∃ G : Finset P.B, k ≤ m →
      ∀ p ≤ full t, (G : Set P.B) ⊆ p.dom → node m p ∈ Aᶜ := by
    by_cases hm : k ≤ m
    · obtain ⟨G, _, hG⟩ := hh _ _ (hk m hm)
      exact ⟨G, fun _ ↦ hG⟩
    exact ⟨∅, fun h ↦ (hm h).elim⟩
  choose φ hφ using hguard
  refine ⟨F, k + 1, φ, fun u hu ↦ ?_, fun m hm p hp he ↦ ?_⟩
  · by_cases h : (full u).Clash (full t)
    · exact hv _ trivial hu h
    rw [full_injective (full_maximal (compatible_full.mp h)).symm]
    exact ht
  by_cases h : p.Clash (full t)
  · exact hv _ (show k < m by omega) hp h
  have hp' := compatible_full.mp h
  rcases he with he | ⟨_, he⟩
  · rw [eq_full he hp']
    exact hk _ (by omega)
  exact hφ m (by omega) p hp' (he.resolve_left h)

theorem top_fiber (hch : Cardinal.continuum.{0} = aleph 1) (ha : Tested A)
    (hs : P.style = .fiber) : TipRule Aᶜ := by
  refine tip_rule_of_tails hs fun t ht ↦ ?_
  obtain ⟨n, hn⟩ := (copies_eventually ha ht).exists
  by_contra h
  have bad (F : Finset P.B) (k : ℤ) :
      ∃ u : P.T, (full u).Match (full t) F ∧
        ∃ y ∈ A, y = tip u ∨ ∃ m ≥ k, y = node m (full u) := by
    have hn : ¬Tail Aᶜ (full t) F k := fun h' ↦ h ⟨F, k, h'⟩
    obtain ⟨u, hu⟩ := not_forall.mp hn
    obtain ⟨hm, hl⟩ := not_imp.mp hu
    by_cases ht' : tip u ∈ A
    · exact ⟨_, hm, _, ht', .inl rfl⟩
    obtain ⟨m, h'⟩ := not_forall.mp (fun h' ↦ hl ⟨ht', h'⟩)
    obtain ⟨hk, hy⟩ := not_imp.mp h'
    exact ⟨_, hm, _, not_not.mp hy, .inr ⟨m, hk, rfl⟩⟩
  refine hn (of_restrictions hch ha fun D ↦ ?_)
  obtain ⟨f, hf, he⟩ := exhaust (P.d.small _ D.property)
  choose v hv u hu hr using fun i ↦ bad (f i) i
  refine ha.seq hu (tendsto_nhds.mpr fun U ho hx ↦ ?_)
  obtain ⟨F, k, hF, hk⟩ := fibre_tail hs ho hx
  filter_upwards [he F hF, eventually_ge_atTop k.toNat] with i hi hi'
  have hm := hk (v i) (((hv i).down hi).trans (match_of_le (cut_le t D) hF).symm)
  change u i ∈ U
  rcases hr i with h' | ⟨m, hm', h'⟩
  · rw [h']
    exact hm.1
  rw [h']
  exact hm.2 _ (by omega)

theorem ordinal_tests (hch : Cardinal.continuum.{0} = aleph 1) : OrdinalTests (Core P) := by
  intro A ha
  apply closed_of_top hch ha
  cases hs : P.style with
  | cross => exact top_cross hch ha hs
  | fiber => exact top_fiber hch ha hs

end Core

end

end TopologyByExample.CubeBeta.Layers
