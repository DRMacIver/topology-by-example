/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneReturns.Carried
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A neighbourhood of a finite orbit segment without repetitions

Joint continuity gives a tower on a single open set around the
starting point, valid for every sufficiently nearby isotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.PlaneReturns
variable {X : Type} [MetricSpace X] {g : X ≃ₜ X} {x : X} {a b k : ℕ}

/-- No positive period through a given time. -/
def AperiodicTo (g : X ≃ₜ X) (k : ℕ) (x : X) : Prop :=
  ∀ j < k, (g ^ (j + 1)) x ≠ x

private theorem ordered (h : AperiodicTo g k x) (hab : a < b) (hb : b ≤ k) :
    (g ^ a) x ≠ (g ^ b) x := by
  intro he
  let j := b - a - 1
  have h' : b = a + (j + 1) := by unfold j; omega
  apply h j (by unfold j; omega)
  rw [h', pow_add, Homeomorph.mul_apply] at he
  exact (g ^ a).injective he.symm

theorem AperiodicTo.distinct (h : AperiodicTo g k x) (ha : a ≤ k) (hb : b ≤ k) (hne : a ≠ b) :
    (g ^ a) x ≠ (g ^ b) x := by
  rcases hne.lt_or_gt with h' | h'
  · exact ordered h h' hb
  exact (ordered h h' ha).symm

variable [CompactSpace X] {U : Set X} {f : X ≃ₜ X} {F : Isotopy.supportedIn U}

private theorem robust (h : AperiodicTo (changed f F) k x) :
    ∀ᶠ p : Isotopy.supportedIn U × X × X in 𝓝 (F, x, x), ∀ a ∈ Iic k,
      ∀ b ∈ Iic k, a ≠ b → (changed f p.1 ^ a) p.2.1 ≠ (changed f p.1 ^ b) p.2.2 := by
  refine (eventually_all_finite (finite_Iic k)).mpr fun a ha ↦
    (eventually_all_finite (finite_Iic k)).mpr fun b hb ↦ ?_
  by_cases hne : a = b
  · exact Eventually.of_forall fun _ h ↦ (h hne).elim
  have hc (n) : Continuous fun p : Isotopy.supportedIn U × X × X ↦
      (changed f p.1 ^ n) p.2.1 :=
    (continuous_power f U n).comp (continuous_fst.prodMk continuous_snd.fst)
  have hc' (n) : Continuous fun p : Isotopy.supportedIn U × X × X ↦
      (changed f p.1 ^ n) p.2.2 :=
    (continuous_power f U n).comp (continuous_fst.prodMk continuous_snd.snd)
  have ht := (isOpen_ne_fun (hc a) (hc' b)).eventually_mem
    (show (F, x, x) ∈ _ from h.distinct ha hb hne)
  exact ht.mono (fun _ h _ ↦ h)

theorem tower_near (h : AperiodicTo (changed f F) k x) :
    ∃ W ∈ 𝓝 x, ∀ᶠ G in 𝓝 F, Tower (changed f G) W k := by
  obtain ⟨A, hA, B, hB, h'⟩ := mem_nhds_prod_iff.mp (robust h)
  obtain ⟨S, hs, T, ht, hst⟩ := mem_nhds_prod_iff.mp hB
  refine ⟨S ∩ T, inter_mem hs ht, ?_⟩
  filter_upwards [hA] with G hg
  intro a ha b hb hn
  apply disjoint_left.mpr
  rintro _ ⟨y, hy, rfl⟩ ⟨z, hz, he⟩
  exact h' (show (G, y, z) ∈ _ from ⟨hg, hst ⟨hy.1, hz.2⟩⟩) a ha b hb hn he.symm

theorem land_near (ho : IsOpen U) (h : (changed f F ^ k) x ∈ U) :
    ∃ W ∈ 𝓝 x, ∀ᶠ G in 𝓝 F, MapsTo (changed f G ^ k) W U := by
  obtain ⟨A, hA, B, hB, h'⟩ := mem_nhds_prod_iff.mp
    ((ho.preimage (continuous_power f U k)).mem_nhds (show (F, x) ∈ _ from h))
  exact ⟨B, hB, eventually_of_mem hA fun G hg y hy ↦ h' (show (G, y) ∈ _ from ⟨hg, hy⟩)⟩

omit [CompactSpace X] in
theorem Tower.mono {V W : Set X} (h : Tower g W k) (hv : V ⊆ W) : Tower g V k :=
  fun a ha b hb hne ↦ (h a ha b hb hne).mono (image_mono hv) (image_mono hv)

end TopologyByExample.FixedPointIndex.PlaneReturns
