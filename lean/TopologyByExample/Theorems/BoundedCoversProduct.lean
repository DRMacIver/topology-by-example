/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczGroupable
public import TopologyByExample.Theorems.PSpaces
import all TopologyByExample.Theorems.HurewiczGroupable
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.LeafBundle025
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Theorems.RetractGames
import TopologyByExample.Theorems.SparseTwin058
import TopologyByExample.Theorems.TargetSumsTransfers

/-!
# Groupable ω-subcovers in products with Lindelöf P-spaces

The product of a strategically Menger space and a Lindelöf P-space has groupable ω-subcovers. In
each finite power a point of the P-space has a neighbourhood on which the slices of countably many
covers do not change, so bounds for the finite selections in the strategic factor work on a whole
strip. Countably many strips cover the product, and one function dominates their bounds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

open CoverGames

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y]

/-- Bounded selections from countable covers pass to continuous images. -/
theorem BoundedCovers.of_surjective (h : BoundedCovers X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : BoundedCovers Y := by
  intro U ho hc
  obtain ⟨b, hb⟩ := h (fun m i ↦ f ⁻¹' U m i) (fun m i ↦ (ho m i).preimage hf) fun m x ↦ hc m (f x)
  refine ⟨b, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hb x

/-- A σ-relatively compact space has bounded selections from countable covers. -/
theorem BoundedCovers.of_sigmaRelative [h : SigmaRelative X] : BoundedCovers X := by
  classical
  intro U ho hc
  obtain ⟨p, hp, hr⟩ := h.out
  have hb (i m : ℕ) : ∃ c, ∀ x ∈ p i, ∃ j ≤ c, x ∈ U m j := by
    rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
    · exact ⟨0, fun x ↦ (he.false x).elim⟩
    obtain ⟨V, hV, hf, hcov⟩ := hr i (range (U m)) ⟨⟨_, mem_range_self 0⟩,
      forall_mem_range.mpr (ho m), fun h ↦ (h rfl).elim, by
        rintro _ ⟨x, rfl⟩
        obtain ⟨j, hj⟩ := hc m x
        exact ⟨_, mem_range_self j, singleton_subset_iff.mpr hj⟩⟩
    choose! g hg using fun v (hv : v ∈ V) ↦ hV hv
    refine ⟨hf.toFinset.sup g, fun x hx ↦ ?_⟩
    obtain ⟨v, hv, hxv⟩ := hcov hx
    exact ⟨g v, Finset.le_sup (f := g) (hf.mem_toFinset.mpr hv), (hg v hv).symm ▸ hxv⟩
  choose c hcb using hb
  refine ⟨fun m ↦ (Finset.range (m + 1)).sup fun i ↦ c i m, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hp.symm ▸ mem_univ x)
  filter_upwards [eventually_ge_atTop i] with m hm
  obtain ⟨j, hj, hx⟩ := hcb i m x hi
  exact ⟨j, hj.trans (Finset.le_sup (f := fun i ↦ c i m)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))), hx⟩

private theorem coarser {σ : TopologicalSpace X} (hle : τ ≤ σ)
    (h : @Wins .point .fin .history X τ) : @Wins .point .fin .history X σ := by
  obtain ⟨F, hF, hw⟩ := h.out
  exact @Wins.mk .point .fin .history X σ ⟨F, hF, fun W hW ↦ hw W fun n ↦
    ⟨(hW n).1, fun u hu ↦ hle u ((hW n).2.1 u hu), (hW n).2.2⟩⟩

/-- A strategically Menger space has bounded selections from countable covers. -/
theorem BoundedCovers.of_strategicMenger (h : Wins .point .fin .history X) : BoundedCovers X := by
  intro U ho hc
  let B : Set (Set X) := range fun q : ℕ × ℕ ↦ U q.1 q.2
  have hle : τ ≤ generateFrom B := le_generateFrom (forall_mem_range.mpr fun q ↦ ho q.1 q.2)
  have hm := coarser hle h
  let _ := generateFrom B
  have : SecondCountableTopology X := .mk' (countable_range _)
  have := sigmaRelative_of_markov (markov_of_second_strategic hm)
  exact BoundedCovers.of_sigmaRelative U
    (fun m i ↦ isOpen_generateFrom_of_mem ⟨(m, i), rfl⟩) hc

/-- Bounded selections survive multiplication by a Lindelöf P-space. -/
theorem BoundedCovers.prod_pSpace [LindelofSpace X] [PSpace Y] [LindelofSpace Y]
    (h : BoundedCovers X) : BoundedCovers (X × Y) := by
  classical
  intro U ho hc
  rcases isEmpty_or_nonempty (X × Y) with he | ⟨⟨x₀, y₀⟩⟩
  · exact ⟨0, fun x ↦ (he.false x).elim⟩
  have strip (y : Y) : ∃ (W : Set Y) (b : ℕ → ℕ), IsOpen W ∧ y ∈ W ∧
      ∀ x, ∀ᶠ m in atTop, ∀ z ∈ W, ∃ i ≤ b m, (x, z) ∈ U m i := by
    have hbox (m : ℕ) (x : X) : ∃ (i : ℕ) (V : Set X) (W : Set Y), IsOpen V ∧ IsOpen W ∧ x ∈ V ∧
        y ∈ W ∧ V ×ˢ W ⊆ U m i := by
      obtain ⟨i, hi⟩ := hc m (x, y)
      exact ⟨i, isOpen_prod_iff.mp (ho m i) x y hi⟩
    choose i V W hV hW hx hy hsub using hbox
    have hcount (m : ℕ) : ∃ e : ℕ → X, ⋃ n, V m (e n) = univ := by
      obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover (V m)
        fun x ↦ (hV m x).mem_nhds (hx m x)
      have hne : t.Nonempty := by
        obtain ⟨x, hx, -⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x₀)
        exact ⟨x, hx⟩
      obtain ⟨e, rfl⟩ := ht.exists_eq_range hne
      exact ⟨e, by rwa [biUnion_range] at hcov⟩
    choose e he using hcount
    obtain ⟨c, hc⟩ := h (fun m n ↦ V m (e m n)) (fun m n ↦ hV _ _) fun m x ↦
      mem_iUnion.mp ((he m).symm ▸ mem_univ x)
    refine ⟨⋂ q : ℕ × ℕ, W q.1 (e q.1 q.2),
      fun m ↦ (Finset.range (c m + 1)).sup fun n ↦ i m (e m n),
      PSpace.isOpen_iInter _ fun q ↦ hW _ _, mem_iInter.mpr fun q ↦ hy _ _, fun x ↦ ?_⟩
    filter_upwards [hc x] with m ⟨n, hn, hxn⟩ z hz
    exact ⟨_, Finset.le_sup (f := fun n ↦ i m (e m n))
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)), hsub _ _ ⟨hxn, mem_iInter.mp hz (m, n)⟩⟩
  choose W b hW hy hb using strip
  obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover W fun y ↦ (hW y).mem_nhds (hy y)
  have hne : t.Nonempty := by
    obtain ⟨y, hy, -⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ y₀)
    exact ⟨y, hy⟩
  obtain ⟨e, rfl⟩ := ht.exists_eq_range hne
  rw [biUnion_range] at hcov
  refine ⟨fun m ↦ (Finset.range (m + 1)).sup fun l ↦ b (e l) m, fun ⟨x, y⟩ ↦ ?_⟩
  obtain ⟨l, hl⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ y)
  filter_upwards [hb (e l) x, eventually_ge_atTop l] with m hm hlm
  obtain ⟨i, hi, hx⟩ := hm y hl
  exact ⟨i, hi.trans (Finset.le_sup (f := fun l ↦ b (e l) m)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hlm))), hx⟩

/-- Finite powers of strategically Menger spaces are strategically Menger. -/
theorem strategicMenger_pow (h : Wins .point .fin .history X) (k : ℕ) :
    Wins .point .fin .history (Fin k → X) := by
  induction k with
  | zero =>
    have := sigmaRelative_of_sigmaCompact (X := Fin 0 → X)
    exact markov_of_sigmaRelative.strategic
  | succ k ih =>
    exact (TargetTransfers.prod_history h ih).of_retract
      (i := fun f : Fin (k + 1) → X ↦ (f 0, Fin.tail f)) (p := fun q ↦ Fin.cons q.1 q.2)
      (by fun_prop) (by fun_prop) fun f ↦ Fin.cons_self_tail f

/-- The product of a strategically Menger space and a Lindelöf P-space has groupable
ω-subcovers. -/
theorem OmegaChooseGroupable.prod_pSpace [PSpace Y] [LindelofSpace Y]
    (h : Wins .point .fin .history X) : OmegaChooseGroupable (X × Y) := by
  have hs (k : ℕ) := strategicMenger_pow h k
  have hl (k : ℕ) : LindelofSpace (Fin k → X) :=
    countableSubcover_omega_iff_lindelof_fin.mp (omegaMenger_of_strategic h).countable k
  have hY (k : ℕ) : LindelofSpace (Fin k → Y) := PSpace.lindelofSpace_pi (Z := fun _ ↦ Y)
  let f (k : ℕ) : (Fin k → X) × (Fin k → Y) → Fin k → X × Y := fun q j ↦ (q.1 j, q.2 j)
  have hf (k : ℕ) : Continuous (f k) :=
    continuous_pi fun j ↦ ((continuous_apply j).comp continuous_fst).prodMk
      ((continuous_apply j).comp continuous_snd)
  have hsurj (k : ℕ) : Function.Surjective (f k) := fun g ↦
    ⟨(fun j ↦ (g j).1, fun j ↦ (g j).2), rfl⟩
  refine .of_boundedCovers_powers (countableSubcover_omega_iff_lindelof_fin.mpr fun k ↦ ?_)
    fun k ↦ ?_
  · have : LindelofSpace ((Fin k → X) × (Fin k → Y)) := by
      have : LindelofSpace ((Fin k → Y) × (Fin k → X)) := PSpace.lindelofSpace_prod
      exact ⟨by
        simpa [Prod.swap_surjective.range_eq] using isLindelof_univ.image
          (Homeomorph.prodComm (Fin k → Y) (Fin k → X)).continuous⟩
    exact ⟨by simpa [(hsurj k).range_eq] using isLindelof_univ.image (hf k)⟩
  · exact (BoundedCovers.of_strategicMenger (hs k)).prod_pSpace.of_surjective (hf k) (hsurj k)

end TopologyByExample.SelectionPrinciples
