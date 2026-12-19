/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotExtension
import Mathlib.Tactic.TypeStar

/-!
# Matching finitely many labelled Z-sets in the Hilbert cube

Keep a finite family of matches and perturb its realizing homeomorphism to
match one further piece. The candidate images approximate maps arbitrarily
well in the compact-open topology. Labels allow matching different kinds of
pieces in one construction, for instance cubes and singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.Unknot

variable {α : Type*} {F G : Set (α × Set Cube)}

/-- A labelled piece admits a parametrization for which maps into the cube can
be approximated by Z-embeddings onto target pieces with the same label. -/
def CanMatch (p : α × Set Cube) (G : Set (α × Set Cube)) : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K), CompactSpace K ∧
    ∃ f : C(K, Cube), IsZEmbedding f ∧ range f = p.2 ∧
      Dense {g : C(K, Cube) | IsZEmbedding g ∧ (p.1, range g) ∈ G}

/-- All pieces admit approximations on the other side. -/
def CanMatchAll (F G : Set (α × Set Cube)) : Prop := ∀ p ∈ F, CanMatch p G

/-- The image of a piece carries its original label. -/
def carry (h : Cube ≃ₜ Cube) (p : α × Set Cube) : α × Set Cube := (p.1, h '' p.2)

@[simp]
theorem carry_symm (h : Cube ≃ₜ Cube) (p : α × Set Cube) :
    carry h.symm (carry h p) = p := by
  simp only [carry, Homeomorph.image_symm, preimage_image_eq _ h.injective]

theorem carry_symm_iff {h : Cube ≃ₜ Cube} {p q : α × Set Cube} :
    carry h.symm q = p ↔ carry h p = q := by
  constructor
  · rintro rfl
    exact carry_symm h.symm q
  · rintro rfl
    exact carry_symm h p

theorem carry_congr {h h' : Cube ≃ₜ Cube} {p : α × Set Cube} (he : EqOn h h' p.2) :
    carry h p = carry h' p := Prod.ext rfl (he.image_eq)

theorem CanMatch.isZSet {p : α × Set Cube} (hp : CanMatch p G) : IsZSet p.2 := by
  obtain ⟨_, _, _, f, hf, he, -⟩ := hp
  exact he ▸ hf.2

/-- Match one new piece while keeping the given disjoint Z-set fixed on the target side. -/
theorem CanMatch.extend {p : α × Set Cube} (hp : CanMatch p G)
    (h : Cube ≃ₜ Cube) {A : Set Cube} (hA : IsZSet A) (hd : Disjoint (h '' p.2) A)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 h) :
    ∃ t ∈ U, carry t p ∈ G ∧ ∀ x, h x ∈ A → t x = h x := by
  obtain ⟨K, _, _, f, hf, he, hden⟩ := hp
  have hc : Continuous (fun t : Cube ≃ₜ Cube ↦ h.trans t) :=
    continuous_trans.comp (continuous_const.prodMk continuous_id)
  have hu : (fun t ↦ h.trans t) ⁻¹' U ∈ 𝓝 (Homeomorph.refl Cube) :=
    hc.continuousAt.preimage_mem_nhds (by
      rw [show h.trans (Homeomorph.refl Cube) = h from Homeomorph.ext fun _ ↦ rfl]
      exact hU)
  have hdf : Disjoint (range (orbit f h)) A := by
    change Disjoint (range (h ∘ f)) A
    rwa [range_comp, he]
  obtain ⟨D, δ, hδ, ht⟩ := relative_unknotting (K := K) hA hu
  obtain ⟨E, ε, hε, hs⟩ := separation hA.1 (isCompact_range (orbit f h).continuous) hdf
  have hn := mem_nhds_close (D := D ∪ E) (f := orbit f h) (lt_min hδ hε)
  obtain ⟨g, hg, hg'⟩ := mem_closure_iff_nhds.mp (hden (orbit f h)) _ hn
  obtain ⟨hzg, hGg⟩ := hg'
  have hdg : Disjoint (range g) A := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩
    exact hs _ (mem_range_self x) _ ((hg x).symm.mono Finset.subset_union_right (min_le_right _ _))
  obtain ⟨t, htu, htg, hta⟩ := ht _ _ (hf.orbit h) hzg hdf hdg
    (fun x ↦ (hg x).mono Finset.subset_union_left (min_le_left _ _))
  refine ⟨h.trans t, htu, ?_, fun x hx ↦ hta _ hx⟩
  have hm : (h.trans t) ∘ f = g := funext htg
  unfold carry
  rwa [← he, ← range_comp, hm]

/-- A finite partial correspondence realized by one ambient homeomorphism. -/
structure Match (F G : Set (α × Set Cube)) where
  /-- Pieces already treated in the source. -/
  s : Set (α × Set Cube)
  /-- Pieces already treated in the target. -/
  t : Set (α × Set Cube)
  /-- The homeomorphism realizing the matches. -/
  h : Cube ≃ₜ Cube
  /-- Only finitely many source pieces have been treated. -/
  fs : s.Finite
  /-- Only finitely many target pieces have been treated. -/
  ft : t.Finite
  /-- The source pieces belong to the first family. -/
  hs : s ⊆ F
  /-- The target pieces belong to the second family. -/
  ht : t ⊆ G
  /-- Forward matching. -/
  fwd : MapsTo (carry h) s t
  /-- Backward matching. -/
  rev : MapsTo (carry h.symm) t s

namespace Match

/-- The empty match at the identity. -/
def start (F G : Set (α × Set Cube)) : Match F G :=
  ⟨∅, ∅, Homeomorph.refl Cube, finite_empty, finite_empty, empty_subset _, empty_subset _,
    mapsTo_empty _ _, mapsTo_empty _ _⟩

/-- Reverse the correspondence. -/
def symm (m : Match F G) : Match G F :=
  ⟨m.t, m.s, m.h.symm, m.ft, m.fs, m.ht, m.hs, m.rev, m.fwd⟩

/-- An extension preserves all earlier matches pointwise. -/
def Extends (m n : Match F G) : Prop :=
  m.s ⊆ n.s ∧ m.t ⊆ n.t ∧ ∀ p ∈ m.s, EqOn n.h m.h p.2

theorem Extends.refl (m : Match F G) : m.Extends m :=
  ⟨Subset.rfl, Subset.rfl, fun _ _ _ _ ↦ rfl⟩

theorem Extends.trans {m n l : Match F G} (h : m.Extends n) (h' : n.Extends l) :
    m.Extends l :=
  ⟨h.1.trans h'.1, h.2.1.trans h'.2.1,
    fun p hp _ hx ↦ (h'.2.2 p (h.1 hp) hx).trans (h.2.2 p hp hx)⟩

theorem Extends.symm {m n : Match F G} (h : m.Extends n) :
    m.symm.Extends n.symm := by
  refine ⟨h.2.1, h.1, fun q hq y hy ↦ ?_⟩
  apply n.h.injective
  change n.h (n.h.symm y) = n.h (m.h.symm y)
  rw [h.2.2 _ (m.rev hq) (show m.h.symm y ∈ (carry m.h.symm q).2
    from mem_image_of_mem _ hy), n.h.apply_symm_apply, m.h.apply_symm_apply]


private theorem union_isZSet {s : Set (α × Set Cube)} (hs : s.Finite)
    (h : ∀ p ∈ s, IsZSet p.2) : IsZSet (⋃ p ∈ s, p.2) := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty]
    exact isZSet_iff.mpr ⟨isClosed_empty, fun D ε hε ↦
      ⟨id, continuous_id, fun _ ↦ notMem_empty _, fun _ ↦ Close.refl D hε _⟩⟩
  | @insert p s _ _ ih =>
    rw [biUnion_insert]
    exact (h p (mem_insert _ _)).union (ih fun q hq ↦ h q (mem_insert_of_mem _ hq))

private theorem add (m : Match F G) (p : α × Set Cube) (hp : p ∈ F)
    (hf : CanMatchAll F G) (hg : CanMatchAll G F)
    (hd : F.Pairwise fun p q ↦ Disjoint p.2 q.2)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 m.h) :
    ∃ n : Match F G, m.Extends n ∧ p ∈ n.s ∧ n.h ∈ U := by
  by_cases hp' : p ∈ m.s
  · exact ⟨m, Extends.refl _, hp', mem_of_mem_nhds hU⟩
  let A := ⋃ q ∈ m.t, q.2
  have hA : IsZSet A := union_isZSet m.ft fun q hq ↦ (hg q (m.ht hq)).isZSet
  have hdis : Disjoint (m.h '' p.2) A := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ha
    obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp ha
    have hne : p ≠ carry m.h.symm q := ne_of_mem_of_not_mem (m.rev hq) hp' |>.symm
    have hd' := hd hp (m.hs (m.rev hq)) hne
    exact Set.disjoint_left.mp hd' hx ⟨_, hxq, m.h.symm_apply_apply _⟩
  obtain ⟨t, ht, htG, htA⟩ := (hf p hp).extend m.h hA hdis hU
  have hc (q) (hq : q ∈ m.s) : EqOn t m.h q.2 := fun x hx ↦
    htA x (mem_iUnion₂.mpr ⟨_, m.fwd hq, mem_image_of_mem _ hx⟩)
  have hforward : MapsTo (carry t) (insert p m.s) (insert (carry t p) m.t) := by
    rintro q (rfl | hq)
    · exact mem_insert _ _
    · rw [carry_congr (hc _ hq)]
      exact mem_insert_of_mem _ (m.fwd hq)
  have hback : MapsTo (carry t.symm) (insert (carry t p) m.t) (insert p m.s) := by
    rintro q (rfl | hq)
    · rw [carry_symm]
      exact mem_insert _ _
    · have he : carry t.symm q = carry m.h.symm q := by
        rw [carry_symm_iff, carry_congr (hc _ (m.rev hq))]
        exact carry_symm m.h.symm q
      rw [he]
      exact mem_insert_of_mem _ (m.rev hq)
  let n : Match F G := ⟨_, _, t, m.fs.insert p, m.ft.insert _, insert_subset hp m.hs,
    insert_subset htG m.ht, hforward, hback⟩
  exact ⟨n, ⟨subset_insert _ _, subset_insert _ _, hc⟩, mem_insert _ _, ht⟩

/-- One forward step and one backward step can be taken in an arbitrarily
small neighbourhood of the current homeomorphism. -/
theorem add_pair (m : Match F G) {p q : α × Set Cube} (hp : p ∈ F) (hq : q ∈ G)
    (hf : CanMatchAll F G) (hg : CanMatchAll G F)
    (hd : F.Pairwise fun p q ↦ Disjoint p.2 q.2)
    (hd' : G.Pairwise fun p q ↦ Disjoint p.2 q.2)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 m.h) :
    ∃ n : Match F G, m.Extends n ∧ p ∈ n.s ∧ q ∈ n.t ∧ n.h ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨l, hml, hlp, hl⟩ := m.add p hp hf hg hd (ho.mem_nhds hx)
  have ht : (fun h : Cube ≃ₜ Cube ↦ h.symm) ⁻¹' V ∈ 𝓝 l.symm.h :=
    continuous_inverse.continuousAt.preimage_mem_nhds (ho.mem_nhds hl)
  obtain ⟨n, hln, hnq, hn⟩ := l.symm.add q hq hg hf hd' ht
  exact ⟨n.symm, hml.trans hln.symm, hln.2.1 hlp, hnq, hv hn⟩


private theorem carries_limit {h : Cube ≃ₜ Cube} {m : ℕ → Match F G}
    (hm : ∀ n, (m n).Extends (m (n + 1))) (ht : Tendsto (fun n ↦ (m n).h) atTop (𝓝 h))
    (hc : ∀ p ∈ F, ∃ n, p ∈ (m n).s) : MapsTo (carry h) F G := by
  intro p hp
  obtain ⟨n, hn⟩ := hc p hp
  have hmn (k : ℕ) (hk : n ≤ k) : (m n).Extends (m k) := by
    induction k, hk using Nat.le_induction with
    | base => exact Extends.refl _
    | succ k _ ih => exact ih.trans (hm k)
  have he : EqOn h (m n).h p.2 := by
    intro x hx
    apply tendsto_nhds_unique (((continuous_at_point x).tendsto h).comp ht)
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop n] with k hk
    exact ((hmn k hk).2.2 p hn hx).symm
  rw [carry_congr he]
  exact (m n).ht ((m n).fwd hn)

end Match

/-- Match two labelled families of disjoint Z-sets by one ambient homeomorphism.
The two density assumptions allow the forward and backward moves. -/
theorem match_families (hf : CanMatchAll F G) (hg : CanMatchAll G F)
    (hd : F.Pairwise fun p q ↦ Disjoint p.2 q.2)
    (hd' : G.Pairwise fun p q ↦ Disjoint p.2 q.2)
    (cf : F.Countable) (cg : G.Countable) (nf : F.Nonempty) (ng : G.Nonempty)
    {U : Set (Cube ≃ₜ Cube)} (hU : U ∈ 𝓝 (Homeomorph.refl Cube)) :
    ∃ h ∈ U, MapsTo (carry h) F G ∧ MapsTo (carry h.symm) G F := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable (Cube ≃ₜ Cube)
  obtain ⟨f, hF⟩ := cf.exists_eq_range nf
  obtain ⟨g, hG⟩ := cg.exists_eq_range ng
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp hU
  let ρ := fun n : ℕ ↦ (r / 2) / 2 / 2 ^ n
  have hstep (n : ℕ) (m : Match F G) : ∃ l : Match F G,
      m.Extends l ∧ f n ∈ l.s ∧ g n ∈ l.t ∧ l.h ∈ Metric.ball m.h (ρ n) := by
    have hfn : f n ∈ F := hF.symm ▸ mem_range_self n
    have hgn : g n ∈ G := hG.symm ▸ mem_range_self n
    exact m.add_pair hfn hgn hf hg hd hd'
      (Metric.ball_mem_nhds _ (by unfold ρ; positivity))
  choose nextMatch hnext using hstep
  let m : ℕ → Match F G := Nat.rec (Match.start F G) nextMatch
  have hm (n) : (m n).Extends (m (n + 1)) := (hnext n (m n)).1
  have hb (n) : dist (m n).h (m (n + 1)).h ≤ ρ n :=
    (dist_comm _ _).trans_le (Metric.mem_ball.mp (hnext n (m n)).2.2.2).le
  obtain ⟨h, ht⟩ := cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two
    (f := fun n ↦ (m n).h) hb)
  refine ⟨h, hs ?_, Match.carries_limit hm ht ?_,
    Match.carries_limit (m := fun n ↦ (m n).symm) (fun n ↦ (hm n).symm)
      ((continuous_inverse.tendsto h).comp ht) ?_⟩
  · rw [Metric.mem_ball, dist_comm]
    exact (dist_le_of_le_geometric_two_of_tendsto₀ hb ht).trans_lt (half_lt_self hr)
  · intro p hp
    obtain ⟨n, rfl⟩ := (hF ▸ hp : p ∈ range f)
    exact ⟨n + 1, (hnext n (m n)).2.1⟩
  · intro p hp
    obtain ⟨n, rfl⟩ := (hG ▸ hp : p ∈ range g)
    exact ⟨n + 1, (hnext n (m n)).2.2.1⟩

end TopologyByExample.Unknot
