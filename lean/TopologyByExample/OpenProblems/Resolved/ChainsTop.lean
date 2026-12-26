/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03

/-!
# Uncountably many chains with a common top element

Order the disjoint union of uncountably many copies of the natural numbers and a top element, and
take the Scott topology. A neighbourhood of the top contains a final segment of each chain. The
points of a given level form a locally finite family, so singletons form a `σ`-locally finite
network. In a `σ`-locally finite `k`-network only countably many members have infinitely many
points in some chain. Some chain is contained only in members of this kind that also contain
infinitely many points of other chains, and an open set containing the chain and one missing point
for each such member shows that there is no such `k`-network.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ChainsTop

private def Space : Type := Option (ℝ × ℕ)

private def top : Space := none
private def pt (a : ℝ) (i : ℕ) : Space := some (a, i)

private theorem cases_space (x : Space) : x = top ∨ ∃ a i, x = pt a i := by
  obtain _ | ⟨a, i⟩ := x
  · exact Or.inl rfl
  · exact Or.inr ⟨a, i, rfl⟩

private theorem pt_ne {a : ℝ} {i : ℕ} : pt a i ≠ top := Option.some_ne_none _

private theorem pt_inj {a b : ℝ} {i j : ℕ} (h : pt a i = pt b j) : a = b ∧ i = j :=
  Prod.mk.inj (Option.some_injective _ h)

private instance : TopologicalSpace Space where
  IsOpen U := (∀ a i, pt a i ∈ U → top ∈ U ∧ ∀ j ≥ i, pt a j ∈ U) ∧
    (top ∈ U → ∀ a, ∃ k, pt a k ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨trivial, fun _ _ ↦ trivial⟩, fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun a i h ↦ ⟨⟨(hU.1 a i h.1).1, (hV.1 a i h.2).1⟩, fun j hj ↦
      ⟨(hU.1 a i h.1).2 j hj, (hV.1 a i h.2).2 j hj⟩⟩, fun h a ↦ ?_⟩
    obtain ⟨k, hk⟩ := hU.2 h.1 a
    obtain ⟨l, hl⟩ := hV.2 h.2 a
    exact ⟨max k l, (hU.1 a k hk).2 _ (le_max_left _ _), (hV.1 a l hl).2 _ (le_max_right _ _)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun a i ⟨U, hU, h⟩ ↦ ⟨⟨U, hU, ((hS U hU).1 a i h).1⟩, fun j hj ↦
      ⟨U, hU, ((hS U hU).1 a i h).2 j hj⟩⟩, fun ⟨U, hU, h⟩ a ↦ ?_⟩
    obtain ⟨k, hk⟩ := (hS U hU).2 h a
    exact ⟨k, U, hU, hk⟩

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    (∀ a i, pt a i ∈ U → top ∈ U ∧ ∀ j ≥ i, pt a j ∈ U) ∧ (top ∈ U → ∀ a, ∃ k, pt a k ∈ U) :=
  Iff.rfl

/-- The basic neighbourhood of the top given by a function. -/
private def Above (f : ℝ → ℕ) : Set Space := {x | ∀ a i, x = pt a i → f a ≤ i}

private theorem pt_mem_above {f : ℝ → ℕ} {a : ℝ} {i : ℕ} : pt a i ∈ Above f ↔ f a ≤ i := by
  refine ⟨fun h ↦ h a i rfl, fun h b j he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := pt_inj he
  exact h

private theorem top_mem_above (f : ℝ → ℕ) : top ∈ Above f := fun _ _ h ↦ (pt_ne h.symm).elim

private theorem isOpen_above (f : ℝ → ℕ) : IsOpen (Above f) :=
  isOpen_iff.mpr ⟨fun _ _ h ↦ ⟨top_mem_above f, fun _ hj ↦
    pt_mem_above.mpr ((pt_mem_above.mp h).trans hj)⟩, fun _ a ↦ ⟨f a, pt_mem_above.mpr le_rfl⟩⟩

private theorem specLE_top (x : Space) : SpecLE x top := by
  refine specLE_iff_forall_isOpen.mpr fun U hU hx ↦ ?_
  obtain rfl | ⟨a, i, rfl⟩ := cases_space x
  · exact hx
  · exact ((isOpen_iff.mp hU).1 a i hx).1

private theorem specLE_pt {a : ℝ} {i j : ℕ} (h : i ≤ j) : SpecLE (pt a i) (pt a j) :=
  specLE_iff_forall_isOpen.mpr fun _ hU hx ↦ ((isOpen_iff.mp hU).1 a i hx).2 j h

private theorem of_specLE {x : Space} {b : ℝ} {j : ℕ} (h : SpecLE x (pt b j)) :
    ∃ i ≤ j, x = pt b i := by
  classical
  by_contra! hn
  have hx : x ∈ Above (Function.update (fun _ ↦ 0) b (j + 1)) := by
    rintro a i rfl
    by_cases hab : a = b
    · subst hab
      rw [Function.update_self]
      by_contra hij
      exact hn i (by omega) rfl
    · rw [Function.update_of_ne hab]
      exact Nat.zero_le i
  have := pt_mem_above.mp (specLE_iff_forall_isOpen.mp h _ (isOpen_above _) hx)
  rw [Function.update_self] at this
  omega

private theorem scott : ScottTopologySpace Space := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ⟨IsOpen.isSaturated hU, fun D ⟨d, hd⟩ hdir s hs hsU ↦ ?_⟩,
    fun ⟨hsat, hU⟩ ↦ ?_⟩⟩
  · by_contra hn
    have hD : ∀ e ∈ D, e ∉ U := fun e he h ↦ hn ⟨e, he, h⟩
    obtain rfl | ⟨a, i, rfl⟩ := cases_space s
    · obtain rfl | ⟨a, i, rfl⟩ := cases_space d
      · exact hD _ hd hsU
      obtain ⟨k, hk⟩ := (isOpen_iff.mp hU).2 hsU a
      have hub : SpecLE top (pt a k) := by
        refine hs.2 _ fun e he ↦ ?_
        obtain ⟨g, hg, hdg, heg⟩ := hdir _ hd e he
        obtain rfl | ⟨b, j, rfl⟩ := cases_space g
        · exact (hD _ hg hsU).elim
        obtain ⟨_, -, h⟩ := of_specLE hdg
        obtain ⟨rfl, -⟩ := pt_inj h
        refine heg.trans (specLE_pt ?_)
        by_contra hjk
        exact hD _ hg (((isOpen_iff.mp hU).1 a k hk).2 j (not_le.mp hjk).le)
      obtain ⟨_, -, h⟩ := of_specLE hub
      exact pt_ne h.symm
    · have hlt : ∀ e ∈ D, ∃ j < i, e = pt a j := by
        intro e he
        obtain ⟨j, hj, rfl⟩ := of_specLE (hs.1 e he)
        obtain rfl | h := hj.eq_or_lt
        · exact (hD _ he hsU).elim
        · exact ⟨j, h, rfl⟩
      obtain ⟨j, hj, -⟩ := hlt d hd
      have hub : SpecLE (pt a i) (pt a (i - 1)) := by
        refine hs.2 _ fun e he ↦ ?_
        obtain ⟨j, hj, rfl⟩ := hlt e he
        exact specLE_pt (by omega)
      obtain ⟨_, hk, h⟩ := of_specLE hub
      obtain ⟨-, rfl⟩ := pt_inj h
      omega
  · have hup := isSaturated_iff_forall_specLE.mp hsat
    refine isOpen_iff.mpr ⟨fun a i h ↦ ⟨hup _ h _ (specLE_top _), fun j hj ↦
      hup _ h _ (specLE_pt hj)⟩, fun h a ↦ ?_⟩
    have hdir : DirectedOn SpecLE (range (pt a)) := by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      exact ⟨_, ⟨max i j, rfl⟩, specLE_pt (le_max_left _ _), specLE_pt (le_max_right _ _)⟩
    have hlub : IsSpecLUB (range (pt a)) top := by
      refine ⟨fun _ _ ↦ specLE_top _, fun u hu ↦ ?_⟩
      obtain rfl | ⟨b, j, rfl⟩ := cases_space u
      · exact specLE_top _
      · obtain ⟨i, hi, he⟩ := of_specLE (hu _ ⟨j + 1, rfl⟩)
        have := (pt_inj he).2
        omega
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ := hU _ (range_nonempty _) hdir top hlub h
    exact ⟨k, hk⟩

private theorem network : SigmaLocallyFiniteNetwork Space := by
  classical
  let B : ℕ → Set (Set Space) := fun n ↦ Nat.casesOn n {{top}} fun n ↦ range fun a ↦ {pt a n}
  refine ⟨B, fun x U _ hx ↦ ?_, fun n ↦ ?_⟩
  · refine ⟨{x}, ?_, rfl, singleton_subset_iff.mpr hx⟩
    obtain rfl | ⟨a, i, rfl⟩ := cases_space x
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    · exact mem_iUnion.mpr ⟨i + 1, a, rfl⟩
  · cases n with
    | zero =>
      have : Finite (({{top}} : Set (Set Space))) := (finite_singleton _).to_subtype
      exact locallyFinite_of_finite fun b : ({{top}} : Set (Set Space)) ↦ b.val
    | succ n =>
      intro x
      obtain ⟨b, j, hx⟩ : ∃ b j, x ∈ Above (Function.update (fun _ ↦ n + 1) b j) := by
        obtain rfl | ⟨b, j, rfl⟩ := cases_space x
        · exact ⟨0, 0, top_mem_above _⟩
        · exact ⟨b, j, pt_mem_above.mpr (Function.update_self b j (fun _ ↦ n + 1)).le⟩
      refine ⟨_, (isOpen_above _).mem_nhds hx, Set.Finite.of_finite_image
        ((finite_singleton ({pt b n} : Set Space)).subset ?_) Subtype.val_injective.injOn⟩
      rintro _ ⟨⟨_, a, rfl⟩, ⟨_, rfl, h⟩, rfl⟩
      by_cases hab : a = b
      · exact congrArg (fun a ↦ ({pt a n} : Set Space)) hab
      · have := pt_mem_above.mp h
        rw [Function.update_of_ne hab] at this
        omega

private theorem exists_injective {S : ℕ → Set ℝ} (hS : ∀ n, (S n).Infinite) :
    ∃ g : ℕ → ℝ, Function.Injective g ∧ ∀ n, g n ∈ S n := by
  classical
  have h : ∀ (n : ℕ) (F : Finset ℝ), ∃ x ∈ S n, x ∉ F := fun n F ↦
    (hS n).exists_notMem_finset F
  choose c hc hcF using h
  let F : ℕ → Finset ℝ := fun n ↦ Nat.rec ∅ (fun n F ↦ insert (c n F) F) n
  have hF : ∀ n, F (n + 1) = insert (c n (F n)) (F n) := fun _ ↦ rfl
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hF]
    exact Finset.subset_insert _ _
  have key : ∀ m n, m < n → c m (F m) ≠ c n (F n) := fun m n hmn h ↦
    hcF n (F n) (h ▸ hmono (Nat.succ_le_of_lt hmn) (hF m ▸ Finset.mem_insert_self _ _))
  refine ⟨fun n ↦ c n (F n), fun m n h ↦ ?_, fun n ↦ hc _ _⟩
  by_contra hne
  obtain h' | h' := lt_or_gt_of_ne hne
  · exact key m n h' h
  · exact key n m h' h.symm

private theorem tendsto_pt (a : ℝ) : Tendsto (pt a) atTop (𝓝 top) := by
  refine tendsto_nhds.mpr fun U hU h ↦ ?_
  obtain ⟨k, hk⟩ := (isOpen_iff.mp hU).2 h a
  exact mem_atTop_sets.mpr ⟨k, fun j hj ↦ ((isOpen_iff.mp hU).1 a k hk).2 j hj⟩

private theorem not_kNetwork : ¬ SigmaLocallyFiniteKNetwork Space := by
  classical
  rintro ⟨B, hB, hl⟩
  -- the chains in which a set has infinitely many points
  let S : Set Space → Set ℝ := fun F ↦ {a | (pt a ⁻¹' F).Infinite}
  let G : Set (Set Space) := {F | F ∈ ⋃ n, B n ∧ (S F).Nonempty}
  have hG : G.Countable := by
    have hf : ∀ n, {b : B n | (S b.val).Nonempty}.Finite := by
      intro n
      obtain ⟨t, ht, hfin⟩ := hl n top
      refine hfin.subset ?_
      rintro b ⟨a, ha⟩
      obtain ⟨N, hN⟩ := mem_atTop_sets.mp (tendsto_pt a ht)
      obtain ⟨i, hi, hNi⟩ := ha.exists_gt N
      exact ⟨pt a i, hi, hN i hNi.le⟩
    refine (countable_iUnion fun n ↦ ((hf n).image Subtype.val).countable).mono ?_
    rintro F ⟨hF, hS⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hF
    exact mem_iUnion.mpr ⟨n, ⟨F, hn⟩, hS, rfl⟩
  obtain ⟨a, ha⟩ : ∃ a, ∀ F ∈ G, a ∈ S F → (S F).Infinite := by
    by_contra! h
    have hc : (⋃ F ∈ {F ∈ G | (S F).Finite}, S F).Countable :=
      (hG.mono (s₁ := {F ∈ G | (S F).Finite}) fun _ h ↦ h.1).biUnion fun F hF ↦ hF.2.countable
    refine not_countable_univ (α := ℝ) (hc.mono fun a _ ↦ ?_)
    obtain ⟨F, hF, haF, hfin⟩ := h a
    exact mem_biUnion (show F ∈ {F ∈ G | (S F).Finite} from ⟨hF, hfin⟩) haF
  -- the members with infinitely many points in the chosen chain, as a sequence
  let H : Set (Set Space) := {F ∈ G | a ∈ S F}
  have hcov : ∀ f : ℝ → ℕ, f a = 0 → ∃ F ∈ H, F ⊆ Above f := by
    intro f hf
    have hK : IsCompact (insert top (range (pt a))) := (tendsto_pt a).isCompact_insert_range
    obtain ⟨𝓕, h𝓕, hfin, hc, hs⟩ := hB _ hK _ (isOpen_above f) (by
      rintro _ (rfl | ⟨i, rfl⟩)
      · exact top_mem_above f
      · exact pt_mem_above.mpr (hf.trans_le (Nat.zero_le i)))
    have hinf : (⋃ F ∈ 𝓕, pt a ⁻¹' F).Infinite := by
      refine infinite_univ.mono fun i _ ↦ ?_
      obtain ⟨F, hF, h⟩ := hc (Or.inr ⟨i, rfl⟩)
      exact mem_biUnion hF h
    obtain ⟨F, hF, hFi⟩ : ∃ F ∈ 𝓕, (pt a ⁻¹' F).Infinite := by
      by_contra! h
      exact hinf (hfin.biUnion h)
    exact ⟨F, ⟨⟨h𝓕 hF, a, hFi⟩, hFi⟩, (subset_sUnion_of_mem hF).trans hs⟩
  obtain ⟨F₀, hF₀, -⟩ := hcov (fun _ ↦ 0) rfl
  obtain ⟨e, he⟩ := (hG.mono fun F (hF : F ∈ H) ↦ hF.1).exists_eq_range ⟨F₀, hF₀⟩
  have heH : ∀ n, e n ∈ H := fun n ↦ he ▸ mem_range_self n
  obtain ⟨g, hg, hgS⟩ := exists_injective (S := fun n ↦ S (e n) \ {a}) fun n ↦
    (ha _ (heH n).1 (heH n).2).sdiff (finite_singleton a)
  have hj : ∀ n, ∃ j, pt (g n) j ∈ e n := fun n ↦
    (show (pt (g n) ⁻¹' e n).Infinite from (hgS n).1).nonempty
  choose j hj using hj
  let f : ℝ → ℕ := fun b ↦ if h : ∃ n, g n = b then j h.choose + 1 else 0
  have hf : ∀ n, f (g n) = j n + 1 := by
    intro n
    have h : ∃ m, g m = g n := ⟨n, rfl⟩
    have : f (g n) = j h.choose + 1 := dite_eq_left h
    rw [this, hg h.choose_spec]
  obtain ⟨F, hF, hFs⟩ := hcov f (dite_eq_right fun ⟨n, hn⟩ ↦ (hgS n).2 hn)
  obtain ⟨n, rfl⟩ := he ▸ hF
  have := pt_mem_above.mp (hFs (hj n))
  rw [hf] at this
  omega

open FrontierMined in
/-- A Scott space with a `σ`-locally finite network need not have a `σ`-locally finite
`k`-network. -/
theorem op11454 : RankedTriple0795 := ⟨Space, inferInstance, scott, not_kNetwork, network⟩

end TopologyByExample.OpenProblems.Resolved.ChainsTop
