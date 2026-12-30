/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.Perfect
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Mapping a compact subset of a Čech-complete space onto Cantor space

Keep the whole compact set of pairs consisting of a branch and a point
in all its closed sets. Even if a branch has many points, no point can
lie on two branches. Projecting the pairs onto the second coordinate
identifies the space of pairs with a compact subspace of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function Topology Filter

namespace TopologyByExample.CechCompleteSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Region (A : Set Y) := {U : Set Y // IsOpen U ∧ (U ∩ A).Nonempty}

/-- Split an open set meeting a crowded subspace, requiring both closed
children to lie in a prescribed open set containing the subspace. -/
private theorem fork [CompactSpace Y] [T2Space Y] {A W : Set Y} (ha : Preperfect A)
    (hw : IsOpen W) (hsub : A ⊆ W) (u : Region A) :
    ∃ b : Bool → Region A, (∀ i, closure (b i).val ⊆ u.val ∩ W) ∧
      Disjoint (closure (b false).val) (closure (b true).val) := by
  obtain ⟨x, hxu, hxa⟩ := u.prop.2
  obtain ⟨y, ⟨hyu, hya⟩, hne⟩ := preperfect_iff_nhds.mp ha x hxa _
    (u.prop.1.mem_nhds hxu)
  obtain ⟨p, q, hp, hq, hxp, hyq, hd⟩ := t2_separation hne.symm
  obtain ⟨s, ⟨hxs, hs⟩, hsp⟩ := (hasBasis_opens_closure x).mem_iff.mp
    (((u.prop.1.inter hw).inter hp).mem_nhds ⟨⟨hxu, hsub hxa⟩, hxp⟩)
  obtain ⟨t, ⟨hyt, ht⟩, htq⟩ := (hasBasis_opens_closure y).mem_iff.mp
    (((u.prop.1.inter hw).inter hq).mem_nhds ⟨⟨hyu, hsub hya⟩, hyq⟩)
  refine ⟨fun i ↦ if i then ⟨t, ht, y, hyt, hya⟩ else ⟨s, hs, x, hxs, hxa⟩,
    ?_, hd.mono (hsp.trans inter_subset_right) (htq.trans inter_subset_right)⟩
  rintro (_ | _)
  · exact hsp.trans inter_subset_left
  · exact htq.trans inter_subset_left

/-- The node reached at a finite stage depends only on finitely many bits. -/
private theorem eventually_node {I : Type*} (b : ℕ → I → Bool → I)
    (t : (ℕ → Bool) → ℕ → I) (root : I) (h0 : ∀ a, t a 0 = root)
    (hs : ∀ a n, t a (n + 1) = b n (t a n) (a n))
    (a : ℕ → Bool) (n : ℕ) : ∀ᶠ c in 𝓝 a, t c n = t a n := by
  induction n with
  | zero => exact Eventually.of_forall fun c ↦ (h0 c).trans (h0 a).symm
  | succ n ih =>
    have h : ∀ᶠ c in 𝓝 a, c n = a n := by
      have hcn : Continuous (fun c : ℕ → Bool ↦ c n) := continuous_apply n
      have ho : IsOpen {c : ℕ → Bool | c n = a n} :=
        (isOpen_discrete ({a n} : Set Bool)).preimage hcn
      exact ho.mem_nhds (show a n = a n from rfl)
    filter_upwards [ih, h] with c hc hn
    rw [hs, hs, hc, hn]

/-- Pairs of a branch and a point in all the closed sets on that branch. -/
private def pairs {A : Set Y} (t : (ℕ → Bool) → ℕ → Region A) :
    Set ((ℕ → Bool) × Y) := {z | ∀ n, z.2 ∈ closure (t z.1 n).val}

private theorem closed_pairs {A : Set Y} (t : (ℕ → Bool) → ℕ → Region A)
    (hl : ∀ a n, ∀ᶠ c in 𝓝 a, t c n = t a n) : IsClosed (pairs t) := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨n, hn⟩ := not_forall.mp (show ¬∀ n, z.2 ∈ closure (t z.1 n).val from hz)
  have he := (continuous_fst.tendsto z).eventually (hl z.1 n)
  have ho : ∀ᶠ w in 𝓝 z, w.2 ∉ closure (t z.1 n).val :=
    (isClosed_closure.isOpen_compl.preimage continuous_snd).mem_nhds hn
  filter_upwards [he, ho] with w hw hm
  intro h
  exact hm (hw ▸ h n)

private theorem branch_injective {A : Set Y} (t : (ℕ → Bool) → ℕ → Region A)
    (b : ℕ → Region A → Bool → Region A)
    (h0 : ∀ a c, t a 0 = t c 0) (hs : ∀ a n, t a (n + 1) = b n (t a n) (a n))
    (hd : ∀ n u, Disjoint (closure (b n u false).val) (closure (b n u true).val)) :
    Injective fun z : pairs t ↦ z.val.2 := by
  rintro ⟨⟨a, x⟩, ha⟩ ⟨⟨c, y⟩, hc⟩ (h : x = y)
  subst y
  change ∀ n, x ∈ closure (t a n).val at ha
  change ∀ n, x ∈ closure (t c n).val at hc
  have step (n : ℕ) (he : t a n = t c n) : a n = c n := by
    have hu := ha (n + 1)
    have hv := hc (n + 1)
    rw [hs, he] at hu
    rw [hs] at hv
    cases h₁ : a n <;> cases h₂ : c n
    · rfl
    · rw [h₁] at hu
      rw [h₂] at hv
      exact (disjoint_left.mp (hd n (t c n)) hu hv).elim
    · rw [h₁] at hu
      rw [h₂] at hv
      exact (disjoint_left.mp (hd n (t c n)) hv hu).elim
    · rfl
  have same (n : ℕ) : t a n = t c n := by
    induction n with
    | zero => exact h0 a c
    | succ n ih => rw [hs, hs, step n ih, ih]
  exact Subtype.ext (Prod.ext (funext fun n ↦ step n (same n)) rfl)

/-- An open-set tree in a compactification gives a compact Cantor preimage.
No countability condition on the compactification is required. -/
private theorem compact_projection [T2Space X] [CompactSpace Y] [T2Space Y]
    {e : X → Y} (he : IsEmbedding e) (hg : IsGδ (range e))
    {A : Set Y} (hne : A.Nonempty) (ha : Preperfect A) (hsub : A ⊆ range e) :
    ∃ K : Set X, IsCompact K ∧ ∃ f : K → (ℕ → Bool), Continuous f ∧ Surjective f := by
  obtain ⟨W, hw, hwe⟩ := hg.eq_iInter_nat
  have hwA (n : ℕ) : A ⊆ W n := hsub.trans (hwe.symm ▸ iInter_subset W n)
  choose b hb hd using fun n ↦ fork ha (hw n) (hwA n)
  let root : Region A := ⟨univ, isOpen_univ, by simpa using hne⟩
  let t (a : ℕ → Bool) : ℕ → Region A := Nat.rec root (fun n u ↦ b n u (a n))
  have hs (a : ℕ → Bool) (n : ℕ) : t a (n + 1) = b n (t a n) (a n) := rfl
  have hc := closed_pairs t (eventually_node b t root (fun _ ↦ rfl) hs)
  have : CompactSpace (pairs t) := isCompact_iff_compactSpace.mp hc.isCompact
  have hm (a : ℕ → Bool) (n : ℕ) : closure (t a (n + 1)).val ⊆ (t a n).val ∩ W n :=
    hb n (t a n) (a n)
  have hsurj : Surjective (fun z : pairs t ↦ z.val.1) := by
    intro a
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ closure (t a n).val) (fun n ↦
        ((hm a n).trans inter_subset_left).trans subset_closure)
      (fun n ↦ ((t a n).prop.2.mono inter_subset_left).closure)
      isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
    exact ⟨⟨(a, y), mem_iInter.mp hy⟩, rfl⟩
  have hr (z : pairs t) : z.val.2 ∈ range e := by
    rw [hwe]
    exact mem_iInter.mpr fun n ↦ (hm z.val.1 n (z.prop (n + 1))).2
  choose g hg using hr
  have hgc : Continuous g := he.continuous_iff.mpr (by
    rw [show e ∘ g = fun z ↦ z.val.2 from funext hg]
    exact continuous_snd.comp continuous_subtypeVal)
  have hgi : Injective g := by
    intro z w h
    apply branch_injective t b (fun _ _ ↦ rfl) hs hd
    exact (hg z).symm.trans ((congrArg e h).trans (hg w))
  let i := (hgc.isClosedEmbedding hgi).isEmbedding.toHomeomorph
  exact ⟨range g, isCompact_range hgc, (fun z : pairs t ↦ z.val.1) ∘ i.symm,
    (continuous_fst.comp continuous_subtypeVal).comp i.symm.continuous,
    hsurj.comp i.symm.surjective⟩

/-- A non-scattered Čech-complete space contains a compact subspace that
maps continuously onto Cantor space. -/
public theorem exists_compact_surjection [h : CechCompleteSpace X] (hn : ¬ScatteredSpace X) :
    ∃ K : Set X, IsCompact K ∧ ∃ f : K → (ℕ → Bool), Continuous f ∧ Surjective f := by
  have := h.t35
  have he : IsDenseEmbedding (stoneCechUnit : X → StoneCech X) := isDenseEmbedding_stoneCechUnit
  obtain ⟨A, ha, hne⟩ : ∃ A : Set X, Preperfect A ∧ A.Nonempty := by
    by_contra! h
    exact hn ⟨fun s hs ↦ by simpa using h s hs⟩
  refine compact_projection he.isEmbedding (isGδ_range he)
    (hne.image stoneCechUnit) ?_ (image_subset_range _ _)
  apply preperfect_iff_nhds.mpr
  rintro _ ⟨x, hx, rfl⟩ U hu
  obtain ⟨y, ⟨hy, hya⟩, hyx⟩ := preperfect_iff_nhds.mp ha x hx _
    (he.continuous.continuousAt.preimage_mem_nhds hu)
  exact ⟨stoneCechUnit y, ⟨hy, mem_image_of_mem _ hya⟩, he.injective.ne hyx⟩

end TopologyByExample.CechCompleteSpace
