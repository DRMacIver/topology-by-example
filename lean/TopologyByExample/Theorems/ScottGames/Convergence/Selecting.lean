/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Convergence.Equivalences
public import TopologyByExample.Theorems.CoherentLimitsSelection
public import TopologyByExample.Theorems.FrechetAlpha
public import TopologyByExample.Theorems.CoreCompactStrongFan
import all TopologyByExample.Theorems.PointGames

/-!
# Selecting a sequence which avoids all its own terms

This adapts the array construction of CoherentLimitsSelection.
Only one limit needs to be prescribed. The supply need not be
a member of the ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.External

variable {X : Type*} [TopologicalSpace X] {p : Ultrafilter X} {S : Set X} {x : X}

/-- Even restricting the supply to any closed filter member leaves
the point in its closure. -/
def Available (p : Ultrafilter X) (S : Set X) (x : X) :=
  ∀ C ∈ p, IsClosed C → x ∈ closure (S ∩ C)

theorem available_of_mem (h : S ∈ p) (hx : ClusterPt x (p : Filter X)) : Available p S x :=
  fun _ hc _ ↦ mem_closure_iff_ultrafilter.mpr
    ⟨p, inter_mem h hc, Ultrafilter.clusterPt_iff.mp hx⟩

/-- Strong selection automatically holds under the two assumptions used below. -/
theorem strong [CoreCompactSpace X] [FrechetUrysohnSpace X] : StronglyFrechetUrysohn X := by
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact StronglyFrechetUrysohn.of_strongFan CoreCompactSpace.strongFanTightness

/-- A sequence with no cluster point among its terms. -/
theorem escape (hf : StronglyFrechetUrysohn X) (ha : Available p S x)
    (hn : ∀ y ∈ S, ¬ClusterPt y (p : Filter X)) :
    ∃ s : ℕ → X, (∀ n, s n ∈ S) ∧ Tendsto s atTop (𝓝 x) ∧
      ∀ n, ¬MapClusterPt (s n) atTop s := by
  have := hf.frechet
  have avoid (t : X) : ∃ C ∈ p, IsClosed C ∧ (t ∈ S → t ∉ C) := by
    by_cases ht : t ∈ S
    · obtain ⟨C, hc, ho, hd⟩ := exists_closed_mem_disjoint_of_no_clusterPt
        isCompact_singleton p.toFilter (show ∀ z ∈ ({t} : Set X), ¬ClusterPt z p.toFilter by
          rintro _ rfl
          exact hn _ ht)
      exact ⟨C, hc, ho, fun _ h ↦ disjoint_left.mp hd h (mem_singleton _)⟩
    · exact ⟨univ, univ_mem, isClosed_univ, fun h ↦ (ht h).elim⟩
  choose E he hc he' using avoid
  let F (n : ℕ) (t : Fin n → ℕ → X) := {z | ∀ i j : Fin n, z ∈ E (t i j)}
  have hem (n : ℕ) (t : Fin n → ℕ → X) : F n t ∈ p :=
    eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ he (t i j)
  have hef (n : ℕ) (t : Fin n → ℕ → X) : IsClosed (F n t) := by
    rw [show F n t = ⋂ i : Fin n, ⋂ j : Fin n, E (t i j) by ext; simp [F]]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ hc _
  obtain ⟨b, hb⟩ := WSpace.play
    (fun n t ↦ {u : ℕ → X | (∀ j, u j ∈ S ∩ F n t) ∧ Tendsto u atTop (𝓝 x)})
    (fun n t ↦ mem_closure_iff_seq_limit.mp (ha _ (hem n t) (hef n t)))
  let A (m : ℕ) := ⋃ i ≥ m, range (b i)
  have hd : Antitone A := fun _ _ h ↦ iUnion₂_subset fun i hi _ hy ↦
    mem_iUnion₂.mpr ⟨i, h.trans hi, hy⟩
  have had (n : ℕ) : x ∈ closure (A n) := mem_closure_iff_seq_limit.mpr
    ⟨b n, fun j ↦ mem_iUnion₂.mpr ⟨n, le_rfl, mem_range_self j⟩, (hb n).2⟩
  obtain ⟨s, hs, ht⟩ := hf A x hd had
  choose r hr hr' using fun i ↦ mem_iUnion₂.mp (hs i)
  choose c hrc using hr'
  have h (n : ℕ) : s n ∈ S := hrc n ▸ ((hb (r n)).1 (c n)).1
  refine ⟨s, h, ht, fun i hi ↦ ?_⟩
  have hu := (hc (s i)).isOpen_compl.mem_nhds (he' (s i) (h i))
  obtain ⟨j, hj, hri, hci⟩ := ((mapClusterPt_iff_frequently.mp hi _ hu).and_eventually
    ((eventually_gt_atTop (r i)).and (eventually_gt_atTop (c i)))).exists
  have he'' := ((hb (r j)).1 (c j)).2 ⟨r i, hri.trans_le (hr j)⟩ ⟨c i, hci.trans_le (hr j)⟩
  change b (r j) (c j) ∈ E (b (r i) (c i)) at he''
  rw [hrc i, hrc j] at he''
  exact hj he''

end TopologyByExample.ScottGame.External
