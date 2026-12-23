/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonSouslinQ.Layer
public import TopologyByExample.Theorems.QSetExtent

/-!
# Finite selections from a Souslin tree and an uncountable Q-set

The nodes below any countable level of a Souslin tree are countable, so countably many functions
decide which minimal nodes a given node extends. One function eventually dominates them all, and
this gives finite sets of representatives at each level. The supports are the branches over a
`Q`-set of size `ℵ₁`. No hypothesis on the bounding number, on Martin's axiom or on the size of
the continuum is used.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The proof of `exists_supports` is adapted from `GruenhageKoszmider.supports`,
written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CorsonSouslinQ

open CardinalCharacteristics MrowkaQSetConstruction SuslinLine

/-! ### Selections in the tree -/

/-- Given sets `D n` of countable ordinals labelled by distinct nodes, finite subsets `F n` can be
chosen such that for each `a` and almost every `n`, if `a ∈ D n` then the node of `a` extends the
node of a member of `F n`. -/
theorem exists_finite_selections (T : BinarySouslinTree) {t : OmegaOne → T.Node}
    (ht : Function.Injective t) (D : ℕ → Set OmegaOne) :
    ∃ F : ℕ → Set OmegaOne, (∀ n, (F n).Finite) ∧ (∀ n, F n ⊆ D n) ∧
      ∀ a, ∃ k, ∀ n ≥ k, a ∈ D n → ∃ b ∈ F n, T.Prefix (t b) (t a) := by
  classical
  let A : Set T.Node := ⋃ n, T.minimals (t '' D n)
  have hA : A.Countable := countable_iUnion fun n ↦ T.minimals_countable _
  obtain ⟨d, hd⟩ := T.exists_height_bound hA
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.1 hA
  have hf : ∀ (s : T.Node) (n : ℕ), ∃ i, (∃ m ∈ T.minimals (t '' D n), T.Prefix m s) →
      ∃ m ∈ T.minimals (t '' D n), T.Prefix m s ∧ e m = i := by
    intro s n
    by_cases h : ∃ m ∈ T.minimals (t '' D n), T.Prefix m s
    · obtain ⟨m, hm, hms⟩ := h
      exact ⟨e m, fun _ ↦ ⟨m, hm, hms, rfl⟩⟩
    · exact ⟨0, fun h' ↦ (h h').elim⟩
  choose f hf using hf
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable ((T.countable_height_le d).image f)
  refine ⟨fun n ↦ {b ∈ D n | t b ∈ T.minimals (t '' D n) ∧ e (t b) ≤ g n}, fun n ↦ ?_,
    fun n b hb ↦ hb.1, fun a ↦ ?_⟩
  · refine Finite.of_finite_image (f := e ∘ t) ((finite_le_nat (g n)).subset ?_) ?_
    · rintro _ ⟨b, hb, rfl⟩
      exact hb.2.2
    · exact fun b hb c hc h ↦ ht (he (mem_iUnion.2 ⟨n, hb.2.1⟩) (mem_iUnion.2 ⟨n, hc.2.1⟩) h)
  · obtain ⟨s, hs, hsa, hmin⟩ : ∃ s, T.height s ≤ d ∧ T.Prefix s (t a) ∧
        ∀ m ∈ A, T.Prefix m (t a) → T.Prefix m s := by
      rcases le_total (T.height (t a)) d with h | h
      · exact ⟨t a, h, T.prefix_refl _, fun _ _ h ↦ h⟩
      · obtain ⟨s, hs, hsa⟩ := T.initial (t a) d h
        exact ⟨s, hs.le, hsa, fun m hm hma ↦
          BinarySouslinTree.prefix_of_height_le hma hsa (hs ▸ hd m hm)⟩
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hg (f s) (mem_image_of_mem f hs))
    refine ⟨k, fun n hn ha ↦ ?_⟩
    obtain ⟨m, hm, hma⟩ := BinarySouslinTree.exists_minimal (mem_image_of_mem t ha)
    obtain ⟨m', hm', hms, hem⟩ := hf s n ⟨m, hm, hmin m (mem_iUnion.2 ⟨n, hm⟩) hma⟩
    obtain ⟨b, hb, rfl⟩ := hm'.1
    exact ⟨b, ⟨hb, hm', hem ▸ hk n hn⟩, T.prefix_trans hms hsa⟩

/-! ### Supports from a `Q`-set -/

/-- Every set of tips of the Cantor tree is closed. -/
private theorem isClosed_tips {Q : Set (ℕ → Bool)} (S : Set Q) :
    IsClosed (MrowkaQSet.tip '' S) := by
  rw [← isOpen_compl_iff, MrowkaQSet.isOpen_iff_forall_tip]
  intro q hq
  refine ⟨0, ?_⟩
  rintro _ hx ⟨p, hp, rfl⟩
  rw [MrowkaQSet.mem_basicNbhd_tip_iff] at hx
  exact hq ⟨p, hp, congrArg _ hx⟩

/-- An uncountable `Q`-set gives an almost disjoint family indexed by `ω₁` such that each
partition of `ω₁` is induced by a set of natural numbers modulo finite sets. -/
theorem exists_supports {Q : Set (ℕ → Bool)} (hQ : ¬ Q.Countable) (hq : IsQSubset Q) :
    ∃ X : OmegaOne → Set ℕ, (∀ a k, ∃ n ≥ k, n ∈ X a) ∧
      ∀ S : Set OmegaOne, ∃ u : Set ℕ, ∀ a, ∃ k, ∀ n ≥ k, n ∈ X a → (n ∈ u ↔ a ∈ S) := by
  have := MrowkaQSet.completelyNormalSpace_of_relative_fSigma hq
  have hcard : #OmegaOne ≤ #Q := by
    change #(Ordinal.omega (1 : Ordinal.{0})).ToType ≤ _
    rw [mk_toType, Ordinal.card_omega]
    exact aleph_one_le_iff.2 (not_le.1 fun h ↦ hQ (le_aleph0_iff_set_countable.1 h))
  obtain ⟨e⟩ := hcard
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat (List Bool)
  let f (a : OmegaOne) (n : ℕ) := c (branchPrefix (e a).val n)
  refine ⟨fun a ↦ range (f a), fun a k ↦ ?_, fun S ↦ ?_⟩
  · have hi : Function.Injective (f a) := fun _ _ h ↦ (branchPrefix_eq_iff _ _ _ _).1 (hc h) |>.1
    obtain ⟨n, hn, hkn⟩ := (infinite_range_of_injective hi).exists_gt k
    exact ⟨n, hkn.le, hn⟩
  · let R := e '' S
    have hd : Disjoint (MrowkaQSet.tip '' R) (MrowkaQSet.tip '' Rᶜ) :=
      disjoint_image_of_injective (fun _ _ h ↦ MrowkaQSet.tip.inj h) disjoint_compl_right
    obtain ⟨U, V, hu, hv, hs, ht, hdis⟩ :=
      normal_separation (isClosed_tips R) (isClosed_tips Rᶜ) hd
    refine ⟨c '' (MrowkaQSet.node ⁻¹' U), fun a ↦ ?_⟩
    have he : e a ∈ R ↔ a ∈ S := e.injective.mem_set_image
    have hk : ∃ k, ∀ m ≥ k, f a m ∈ c '' (MrowkaQSet.node ⁻¹' U) ↔ a ∈ S := by
      by_cases ha : a ∈ S
      · obtain ⟨k, hk⟩ := MrowkaQSet.isOpen_iff_forall_tip.1 hu (e a)
          (hs (mem_image_of_mem _ (he.2 ha)))
        exact ⟨k, fun m hm ↦ iff_of_true
          ⟨_, hk ((MrowkaQSet.mem_basicNbhd_node_iff _ _ _).2 ⟨m, hm, rfl⟩), rfl⟩ ha⟩
      · obtain ⟨k, hk⟩ := MrowkaQSet.isOpen_iff_forall_tip.1 hv (e a)
          (ht (mem_image_of_mem _ (mt he.1 ha)))
        refine ⟨k, fun m hm ↦ iff_of_false ?_ ha⟩
        rintro ⟨s, hsU, hse⟩
        exact disjoint_left.1 hdis hsU
          (hk ((MrowkaQSet.mem_basicNbhd_node_iff _ _ _).2 ⟨m, hm, hc hse⟩))
    obtain ⟨k, hk⟩ := hk
    obtain ⟨l, hl⟩ := ((finite_lt_nat k).image (f a)).bddAbove
    refine ⟨l + 1, ?_⟩
    rintro _ hn ⟨m, rfl⟩
    exact hk m (le_of_not_gt fun h ↦ Nat.not_succ_le_self _ (hn.trans (hl ⟨m, h, rfl⟩)))

/-- A Souslin tree and an uncountable `Q`-set give a system of clopen sets indexed by `ω₁`,
where each point of a level is in countably many of the clopen sets. -/
theorem exists_system (hT : ExistsBinarySouslinTree)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    ∃ G : GruenhageKoszmider.System OmegaOne,
      ∀ n x, {w | x ∈ (G.L n).cone w}.Countable := by
  obtain ⟨T⟩ := hT
  obtain ⟨Q, hunc, hq⟩ := hQ
  obtain ⟨X, hu, hs⟩ := exists_supports hunc hq
  choose t ht using fun a : OmegaOne ↦ T.normal T.root a (T.height_root ▸ bot_le)
  have hinj : Function.Injective t := fun a b h ↦ by rw [← (ht a).1, ← (ht b).1, h]
  refine ⟨{ Label := T.Node, L := fun _ ↦ T.pathLayer, X := X, unbounded := hu, split := hs,
            word := fun a _ ↦ t a,
            nonempty := fun a _ _ ↦ BinarySouslinTree.pathCone_nonempty (t a),
            inj := fun _ ↦ hinj.injOn, cover := fun S ↦ ?_ },
    fun _ ↦ BinarySouslinTree.countable_path⟩
  obtain ⟨F, hf, hsub, hcov⟩ := exists_finite_selections T hinj fun n ↦ {b | b ∈ S ∧ n ∈ X b}
  refine ⟨F, hf, hsub, fun a ha ↦ ?_⟩
  obtain ⟨k, hk⟩ := hcov a
  refine ⟨k, fun n hn hna ↦ ?_⟩
  obtain ⟨b, hb, hba⟩ := hk n hn ⟨ha, hna⟩
  exact (BinarySouslinTree.pathCone_anti hba).trans
    (subset_biUnion_of_mem (u := fun b ↦ T.pathCone (t b)) hb)

end TopologyByExample.CorsonSouslinQ
