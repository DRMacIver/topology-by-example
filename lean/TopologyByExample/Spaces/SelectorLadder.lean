/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# A ladder without a convergent choice of bridges

A bridge has its two endpoints in every neighbourhood. From some level on,
each neighbourhood of the tip contains at least one bridge at each level.
A diagonal argument shows that no choice of one bridge per level converges
to the tip, preventing a path from the bottom to the tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectorLadder

/-- Vertices and bridges, with one point at infinity. -/
inductive Space
  /-- The point at infinity. -/
  | tip
  /-- A vertex on the ray. -/
  | vertex (n : ℕ)
  /-- A bridge joining two adjacent vertices. -/
  | bridge (n : ℕ) (a : Finset ℕ)

open Space

private def code : Space → Option (ℕ ⊕ (ℕ × Finset ℕ))
  | tip => none
  | vertex n => some (.inl n)
  | bridge n a => some (.inr (n, a))

instance : Countable Space :=
  Function.Injective.countable (f := code) (by
    intro x y
    cases x <;> cases y <;> simp [code])

open Classical in
/-- Code the first n membership decisions for a subset of the naturals. -/
def bits (D : Set ℕ) (n : ℕ) := (Finset.range n).filter (· ∈ D)

@[simp] theorem mem_bits (D : Set ℕ) (n i : ℕ) : i ∈ bits D n ↔ i < n ∧ i ∈ D := by
  simp [bits]

instance : TopologicalSpace Space where
  IsOpen U := (∀ n a, bridge n a ∈ U → vertex n ∈ U ∧ vertex (n + 1) ∈ U) ∧
    (tip ∈ U → (∀ᶠ n in atTop, vertex n ∈ U) ∧
      ∀ D : Set ℕ, D ∉ hyperfilter ℕ → ∀ᶠ n in atTop, n ∈ D → bridge n (bits D n) ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨trivial, trivial⟩, fun _ ↦
    ⟨Eventually.of_forall fun _ ↦ trivial, fun _ _ ↦ Eventually.of_forall fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n a h ↦ ?_, fun h ↦ ⟨((hu.2 h.1).1.and (hv.2 h.2).1), fun D hd ↦ ?_⟩⟩
    · exact ⟨⟨(hu.1 _ _ h.1).1, (hv.1 _ _ h.2).1⟩, (hu.1 _ _ h.1).2, (hv.1 _ _ h.2).2⟩
    exact (((hu.2 h.1).2 D hd).and ((hv.2 h.2).2 D hd)).mono fun _ h hn ↦ ⟨h.1 hn, h.2 hn⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro n a ⟨U, hu, h⟩
      exact ⟨⟨U, hu, ((hs U hu).1 _ _ h).1⟩, U, hu, ((hs U hu).1 _ _ h).2⟩
    rintro ⟨U, hu, h⟩
    exact ⟨((hs U hu).2 h).1.mono (fun _ hn ↦ ⟨U, hu, hn⟩), fun D hd ↦
      (((hs U hu).2 h).2 D hd).mono fun _ hh hn ↦ ⟨U, hu, hh hn⟩⟩

private theorem open_vertex (n : ℕ) : IsOpen ({vertex n} : Set Space) := by
  constructor <;> simp

private def span (n : ℕ) (a : Finset ℕ) : Set Space :=
  {bridge n a, vertex n, vertex (n + 1)}

private theorem open_span (n : ℕ) (a : Finset ℕ) : IsOpen (span n a) := by
  refine ⟨fun i b h ↦ ?_, by simp [span]⟩
  obtain ⟨rfl, rfl⟩ : i = n ∧ b = a := by simpa [span] using h
  simp [span]

private theorem minimal {U : Set Space} (ho : IsOpen U) {n : ℕ} {a : Finset ℕ}
    (h : bridge n a ∈ U) : span n a ⊆ U := by
  rintro _ (rfl | rfl | rfl)
  · exact h
  · exact (ho.1 _ _ h).1
  exact (ho.1 _ _ h).2

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hv : ∃ n, vertex n ∈ S
  · obtain ⟨n, hn⟩ := hv
    exact ⟨_, hn, _, (open_vertex n).mem_nhds rfl, inter_subset_left⟩
  by_cases hb : ∃ n a, bridge n a ∈ S
  · obtain ⟨n, a, h⟩ := hb
    refine ⟨_, h, _, (open_span n a).mem_nhds (.inl rfl), ?_⟩
    rintro _ ⟨(rfl | rfl | rfl), hy⟩
    · rfl
    · exact (hv ⟨_, hy⟩).elim
    exact (hv ⟨_, hy⟩).elim
  have ht : S ⊆ {tip} := by
    rintro (_ | n | ⟨n, a⟩) h
    · rfl
    · exact (hv ⟨_, h⟩).elim
    exact (hb ⟨_, _, h⟩).elim
  obtain ⟨x, hx⟩ := hs
  obtain rfl := mem_singleton_iff.mp (ht hx)
  exact ⟨tip, hx, univ, univ_mem, inter_subset_right.trans ht⟩

private def piece (N : ℕ) (P : ℕ → Finset ℕ → Prop) : Set Space := {x | match x with
  | tip => True
  | vertex n => N ≤ n
  | bridge n a => N ≤ n ∧ P n a}

private theorem open_piece {N : ℕ} {P : ℕ → Finset ℕ → Prop}
    (h : ∀ D : Set ℕ, D ∉ hyperfilter ℕ → ∀ᶠ n in atTop, n ∈ D → P n (bits D n)) :
    IsOpen (piece N P) := by
  refine ⟨fun n a hn ↦ ⟨hn.1, Nat.le_succ_of_le hn.1⟩,
    fun _ ↦ ⟨eventually_ge_atTop N, fun D hd ↦ ?_⟩⟩
  exact ((eventually_ge_atTop N).and (h D hd)).mono fun _ hh hn ↦ ⟨hh.1, hh.2 hn⟩

instance : FrechetUrysohnSpace Space := by
  constructor
  rintro S (_ | n | ⟨n, a⟩) h
  · by_contra hs
    have hv : ∀ᶠ n in atTop, vertex n ∉ S := by
      by_contra hn
      obtain ⟨f, hf, hm⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
      exact hs ⟨fun n ↦ vertex (f n), fun n ↦ not_not.mp (hm n),
        tendsto_nhds.mpr fun _ ho hx ↦ hf.tendsto_atTop.eventually (ho.2 hx).1⟩
    obtain ⟨N, hn⟩ := eventually_atTop.mp hv
    let P := fun n a ↦ bridge n a ∉ S
    have ho : IsOpen (piece N P) := by
      apply open_piece
      intro D hd
      by_contra hh
      obtain ⟨f, hf, hm⟩ := extraction_of_frequently_atTop (not_eventually.mp hh)
      have he (n) := not_imp.mp (hm n)
      refine hs ⟨fun n ↦ bridge (f n) (bits D (f n)), fun n ↦ not_not.mp (he n).2,
        tendsto_nhds.mpr fun U hu hx ↦ ?_⟩
      exact (hf.tendsto_atTop.eventually ((hu.2 hx).2 D hd)).mono fun n h ↦ h (he n).1
    obtain ⟨x, hx, hxs⟩ := mem_closure_iff.mp h _ ho trivial
    cases x with
    | tip => exact hs (subset_seqClosure hxs)
    | vertex n => exact hn n hx hxs
    | bridge n a => exact hx.2 hxs
  · obtain ⟨_, rfl, hs⟩ := mem_closure_iff.mp h _ (open_vertex n) rfl
    exact subset_seqClosure hs
  obtain ⟨x, hx, hs⟩ := mem_closure_iff.mp h _ (open_span n a) (.inl rfl)
  exact ⟨fun _ ↦ x, fun _ ↦ hs, tendsto_nhds.mpr fun _ ho hb ↦
    Eventually.of_forall fun _ ↦ minimal ho hb hx⟩

private theorem eventual_bridge {U : Set Space} (ho : IsOpen U) (ht : tip ∈ U) :
    ∀ᶠ n in atTop, ∃ a, bridge n a ∈ U := by
  by_contra h
  have hi := Nat.frequently_atTop_iff_infinite.mp (not_eventually.mp h)
  obtain ⟨D, hd, hinf, hsmall⟩ := exists_infinite_subset_notMem hi (hyperfilter ℕ)
  obtain ⟨N, hn⟩ := eventually_atTop.mp ((ho.2 ht).2 D hsmall)
  obtain ⟨n, hm, hlt⟩ := hinf.exists_gt N
  exact hd hm ⟨_, hn n hlt.le hm⟩

private theorem piece_preconnected {N : ℕ} {P : ℕ → Finset ℕ → Prop}
    (h : ∀ n ≥ N, ∃ a, P n a) : IsPreconnected (piece N P) := by
  have aux {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V)
      (hc : piece N P ⊆ U ∪ V) (ht : tip ∈ U) (hm : (piece N P ∩ V).Nonempty) :
      (piece N P ∩ (U ∩ V)).Nonempty := by
    by_contra he
    have vert : ∃ i ≥ N, vertex i ∈ V := by
      obtain ⟨x, hx, hy⟩ := hm
      cases x with
      | tip => exact (he ⟨tip, trivial, ht, hy⟩).elim
      | vertex i => exact ⟨i, hx, hy⟩
      | bridge i a => exact ⟨i, hx.1, (hv.1 i a hy).1⟩
    obtain ⟨i, hi, hv₀⟩ := vert
    have all (n : ℕ) (hn : i ≤ n) : vertex n ∈ V := by
      induction n, hn using Nat.le_induction with
      | base => exact hv₀
      | succ n hn ih =>
        obtain ⟨a, ha⟩ := h n (hi.trans hn)
        rcases hc (show bridge n a ∈ piece N P from ⟨hi.trans hn, ha⟩) with hb | hb
        · exact (he ⟨vertex n, hi.trans hn, (hu.1 n a hb).1, ih⟩).elim
        exact (hv.1 _ _ hb).2
    obtain ⟨n, hn, hn'⟩ := ((hu.2 ht).1.and (eventually_ge_atTop i)).exists
    exact he ⟨vertex n, hi.trans hn', hn, all n hn'⟩
  intro U V hu hv hc hU hV
  rcases hc (show tip ∈ piece N P from trivial) with ht | ht
  · exact aux hu hv hc ht hV
  rw [inter_comm U V]
  exact aux hv hu (by rwa [union_comm]) ht hU

instance : PreconnectedSpace Space := by
  have he : piece 0 (fun _ _ ↦ True) = univ := by
    ext x
    cases x <;> simp [piece]
  exact ⟨he ▸ piece_preconnected (N := 0) (P := fun _ _ ↦ True) (fun _ _ ↦ ⟨∅, trivial⟩)⟩

instance : LocallyConnectedSpace Space := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hx
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hx
  cases x with
  | tip =>
    obtain ⟨N, hn⟩ := eventually_atTop.mp (eventual_bridge ho hm)
    let P := fun n a ↦ bridge n a ∈ V
    refine ⟨piece N P, Subset.trans ?_ hv, open_piece (ho.2 hm).2, trivial, ⟨tip, trivial⟩,
      piece_preconnected hn⟩
    rintro (_ | n | ⟨n, a⟩) hy
    · exact hm
    · obtain ⟨a, ha⟩ := hn n hy
      exact (ho.1 n a ha).1
    exact hy.2
  | vertex n =>
    exact ⟨_, (singleton_subset_iff.mpr hm).trans hv, open_vertex n, rfl, isConnected_singleton⟩
  | bridge n a =>
    refine ⟨_, (minimal ho hm).trans hv, open_span n a, .inl rfl,
      ⟨bridge n a, .inl rfl⟩, ?_⟩
    intro A B ha hb hc hA hB
    rcases hc (show bridge n a ∈ span n a from .inl rfl) with h | h
    · obtain ⟨y, hy, h'⟩ := hB
      exact ⟨y, hy, minimal ha h hy, h'⟩
    obtain ⟨y, hy, h'⟩ := hA
    exact ⟨y, hy, h', minimal hb h hy⟩

/-- No choice of one bridge per level converges to the tip. -/
theorem no_selection (f : ℕ → Finset ℕ) :
    ¬ Tendsto (fun n ↦ bridge n (f n)) atTop (𝓝 tip) := by
  intro ht
  let G := hyperfilter ℕ
  let B : Set ℕ := {i | {n | i ∈ f n} ∈ G}
  have matchBit (i : ℕ) : ∀ᶠ n in G.toFilter, i ∈ f n ↔ i ∈ B := by
    by_cases hi : i ∈ B
    · exact (show ∀ᶠ n in G.toFilter, i ∈ f n from hi).mono fun n hn ↦ iff_of_true hn hi
    have h : {n | i ∈ f n} ∉ G := hi
    exact (show ∀ᶠ n in G.toFilter, i ∉ f n from Ultrafilter.compl_mem_iff_notMem.mpr h).mono
      fun n hn ↦ iff_of_false hn hi
  have avoid : ∀ᶠ n in G.toFilter, B ∉ G → n ∉ B := by
    by_cases hb : B ∈ G
    · exact Eventually.of_forall fun _ h ↦ (h hb).elim
    exact (show ∀ᶠ n in G.toFilter, n ∉ B from Ultrafilter.compl_mem_iff_notMem.mpr hb).mono
      fun _ hn _ ↦ hn
  have step (k : ℕ) : ∃ n ≥ k, (B ∉ G → n ∉ B) ∧ ∀ i < k, i ∈ f n ↔ i ∈ B := by
    have hk : ∀ᶠ n in G.toFilter, k ≤ n :=
      (eventually_ge_atTop k).filter_mono (hyperfilter_le_cofinite.trans Nat.cofinite_eq_atTop.le)
    exact (hk.and (avoid.and ((eventually_all_finite (finite_Iio k)).mpr fun i _ ↦
      matchBit i))).exists
  choose g hg hav hm using step
  let P (n : ℕ) (a : Finset ℕ) := n ∈ range g → a ≠ f n
  have ho : IsOpen (piece 0 P) := by
    apply open_piece
    intro D hd
    by_cases he : D = B
    · subst D
      exact Eventually.of_forall fun _ hn ⟨k, he⟩ ↦ (hav k hd (he.symm ▸ hn)).elim
    have hdiff : ∃ i, ¬ (i ∈ D ↔ i ∈ B) := by
      by_contra! h
      exact he (Set.ext h)
    obtain ⟨i, hi⟩ := hdiff
    have hall : ∀ᶠ n in atTop, n ∉ g '' Iic i := by
      rw [← Nat.cofinite_eq_atTop]
      exact ((finite_Iic i).image g).eventually_cofinite_notMem
    refine hall.mono ?_
    rintro _ hn _ ⟨k, rfl⟩ hbits
    have hik : i < k := lt_of_not_ge fun h ↦ hn ⟨k, h, rfl⟩
    have hi' := hm k i hik
    rw [← hbits, mem_bits] at hi'
    exact hi (by simpa [hik.trans_le (hg k)] using hi')
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht.eventually (ho.eventually_mem
    (show tip ∈ piece 0 P from trivial)))
  exact (hn (g N) (hg N)).2 (mem_range_self _) rfl

private def initial (N : ℕ) : Set Space := {x | match x with
  | tip => False
  | vertex n => n ≤ N
  | bridge n _ => n < N}

private theorem open_initial (N : ℕ) : IsOpen (initial N) :=
  ⟨fun _ _ h ↦ ⟨Nat.le_of_lt h, h⟩, fun h ↦ (show False from h).elim⟩

private theorem crosses {K : Set Space} (hc : IsPreconnected K) (hb : vertex 0 ∈ K)
    (ht : tip ∈ K) (n : ℕ) : ∃ a, bridge n a ∈ K := by
  by_contra! hn
  have ho : IsOpen (piece (n + 1) fun _ _ ↦ True) :=
    open_piece fun _ _ ↦ Eventually.of_forall fun _ _ ↦ trivial
  have hcov : K ⊆ initial n ∪ piece (n + 1) fun _ _ ↦ True := by
    rintro (_ | k | ⟨k, a⟩) hk
    · exact .inr trivial
    · exact le_or_gt k n
    rcases lt_or_ge k n with h | h
    · exact .inl h
    exact .inr ⟨lt_of_le_of_ne h (by rintro rfl; exact hn a hk), trivial⟩
  obtain ⟨x, _, hu, hv⟩ := hc _ _ (open_initial n) ho hcov
    ⟨vertex 0, hb, Nat.zero_le n⟩ ⟨tip, ht, trivial⟩
  cases x with
  | tip => exact hu
  | vertex k => exact (not_lt_of_ge (show k ≤ n from hu)) hv
  | bridge k a => exact (not_lt_of_ge (show n ≤ k from Nat.le_of_succ_le hv.1)) hu

private theorem bounded {K : Set Space} (hc : IsCompact K) (ht : tip ∉ K) :
    ∃ N, K ⊆ initial N := by
  have hmono : Monotone initial := by
    intro i j hij
    rintro (_ | k | ⟨k, a⟩) h
    · exact (show False from h).elim
    · exact Nat.le_trans h hij
    exact lt_of_lt_of_le h hij
  refine hc.elim_directed_cover initial open_initial ?_ hmono.directed_le
  rintro (_ | k | ⟨k, a⟩) h
  · exact (ht h).elim
  · exact mem_iUnion.mpr ⟨k, Nat.le_refl k⟩
  exact mem_iUnion.mpr ⟨k + 1, Nat.lt_succ_self _⟩

/-- A path from the bottom vertex to the tip would yield a convergent selector. -/
theorem not_pathConnected : ¬ PathPreconnectedSpace Space := by
  intro h
  obtain ⟨p⟩ := h.joined (vertex 0) tip
  choose f hf using crosses (isPreconnected_range p.continuous)
    (show vertex 0 ∈ range p from ⟨0, p.source⟩) (show tip ∈ range p from ⟨1, p.target⟩)
  apply no_selection f
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  obtain ⟨N, hn⟩ := bounded ((isCompact_range p.continuous).diff hu) (fun hh ↦ hh.2 hx)
  refine (eventually_ge_atTop N).mono fun n hle ↦ ?_
  by_contra hh
  exact (not_lt_of_ge hle) (hn ⟨hf n, hh⟩)

/-- Connectedness and local path connectedness would imply path connectedness. -/
theorem not_locallyPathConnected : ¬ LocallyPathConnectedSpace Space :=
  fun _ ↦ not_pathConnected pathPreconnectedSpace_of_locallyPathConnectedSpace

private theorem finite_away {K : Set Space} (hk : IsCompact K) (ht : tip ∉ K) :
    K.Finite := by
  let V (i : ℕ × Finset ℕ) := span i.1 i.2
  have cov : K ⊆ ⋃ i, V i := by
    rintro (_ | n | ⟨n, a⟩) hx
    · exact (ht hx).elim
    · exact mem_iUnion.mpr ⟨(n, ∅), .inr (.inl rfl)⟩
    exact mem_iUnion.mpr ⟨(n, a), .inl rfl⟩
  obtain ⟨t, h⟩ := hk.elim_finite_subcover V (fun _ ↦ open_span _ _) cov
  exact (t.finite_toSet.biUnion (fun i _ ↦ show (V i).Finite by simp [V, span])).subset h

instance : CoherentSpace Space := by
  constructor
  intro K L hk _ hl _
  by_cases ht : tip ∈ K ∩ L
  · refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hc ht)
    have hs : ((K ∩ L) \ U a).Finite :=
      (finite_away (hk.diff (ho a)) (fun h ↦ h.2 ha)).subset
        (fun _ h ↦ ⟨h.1.1, h.2⟩)
    obtain ⟨F, hf⟩ := hs.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
    classical
    refine ⟨insert a F, fun x hx ↦ ?_⟩
    by_cases h : x ∈ U a
    · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, h⟩
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (hf ⟨hx, h⟩)
    exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hxb⟩
  by_cases h : tip ∈ K
  · exact ((finite_away hl (fun h' ↦ ht ⟨h, h'⟩)).subset inter_subset_right).isCompact
  exact ((finite_away hk h).subset inter_subset_left).isCompact

/-- A compact neighbourhood of the tip would give a convergent choice on a tail. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro _
  obtain ⟨K, hk, ht⟩ := exists_compact_mem_nhds tip
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp ht
  have hm (n : ℕ) : ∃ a, (∃ b, bridge n b ∈ V) → bridge n a ∈ K := by
    by_cases h : ∃ b, bridge n b ∈ V
    · obtain ⟨b, hb⟩ := h
      exact ⟨b, fun _ ↦ hv hb⟩
    exact ⟨∅, fun he ↦ (h he).elim⟩
  choose f hf using hm
  refine no_selection f (tendsto_nhds.mpr fun U hu hU ↦ ?_)
  obtain ⟨N, hn⟩ := bounded (hk.diff hu) (fun h ↦ h.2 hU)
  filter_upwards [eventual_bridge ho hx, eventually_ge_atTop N] with n h hle
  by_contra hh
  exact (not_lt_of_ge hle) (hn ⟨hf n h, hh⟩)

private theorem open_except {P : ℕ → Finset ℕ → Prop}
    (h : ∀ n > 0, ∀ a, P n a) : IsOpen (piece 0 P) :=
  open_piece fun _ _ ↦ (eventually_gt_atTop 0).mono fun n hn _ ↦ h n hn _

private theorem closed_bridge (a : Finset ℕ) : IsClosed ({bridge 0 a} : Set Space) := by
  have he : ({bridge 0 a} : Set Space)ᶜ = piece 0 (fun n b ↦ n ≠ 0 ∨ b ≠ a) := by
    ext x
    cases x <;> simp [piece]; tauto
  rw [← isOpen_compl_iff, he]
  exact open_except fun _ h _ ↦ .inl h.ne'

/-- Two distinct bridges on the first level are closed and share an endpoint. -/
theorem not_normal : ¬ NormalSpace Space := by
  intro _
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ :=
    normal_separation (closed_bridge ∅) (closed_bridge {0}) (by simp)
  exact disjoint_left.mp hd (hu.1 0 ∅ (hs rfl)).1 (hv.1 0 {0} (ht rfl)).1

/-- Every regular open set containing a bridge must contain the parallel bridges. -/
theorem not_semiregular : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨U, hu, hx, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show bridge 0 ∅ ∈ span 0 ∅ from .inl rfl) (open_span 0 ∅)
  have hU : IsOpen U := IsRegularOpen.isOpen hu
  have hm := hU.1 _ _ hx
  have hc : span 0 {0} ⊆ closure U := by
    rintro _ (rfl | rfl | rfl)
    · exact mem_closure_iff.mpr fun V hv hy ↦ ⟨_, (hv.1 _ _ hy).1, hm.1⟩
    · exact subset_closure hm.1
    exact subset_closure hm.2
  have he : interior (closure U) = U := hu
  have hi := interior_maximal hc (open_span 0 {0})
  rw [he] at hi
  have hz := hs (hi (show bridge 0 {0} ∈ span 0 {0} from .inl rfl))
  simp [span] at hz

/-- Each first-level bridge can be assigned a separate member of a countable cover. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  let U (a : Finset ℕ) := piece 0 (fun n b ↦ n ≠ 0 ∨ b = a)
  have ho (a) : IsOpen (U a) := open_except fun _ h _ ↦ .inl h.ne'
  have hc : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    rintro (_ | n | ⟨n, a⟩)
    · exact mem_sUnion.mpr ⟨U ∅, mem_range_self _, trivial⟩
    · exact mem_sUnion.mpr ⟨U ∅, mem_range_self _, Nat.zero_le n⟩
    exact mem_sUnion.mpr ⟨U a, mem_range_self _, Nat.zero_le n, .inr rfl⟩
  obtain ⟨V, hv, hcov, hf, hr⟩ := h.pointFinite_refinement _ (countable_range U)
    (by rintro _ ⟨a, rfl⟩; exact ho a) hc
  have chooseV (n : ℕ) : ∃ W : V, bridge 0 {n} ∈ W.val := by
    obtain ⟨W, hw, hb⟩ := mem_sUnion.mp
      (show bridge 0 {n} ∈ ⋃₀ V from hcov.symm ▸ mem_univ _)
    exact ⟨⟨W, hw⟩, hb⟩
  choose W hw using chooseV
  have hi : Function.Injective W := by
    intro m n he
    obtain ⟨_, ⟨a, rfl⟩, hs⟩ := hr _ (W n).property
    have hm := hw m
    rw [he] at hm
    have h₁ : ({m} : Finset ℕ) = a := (hs hm).2.resolve_left (not_not.mpr rfl)
    have h₂ : ({n} : Finset ℕ) = a := (hs (hw n)).2.resolve_left (not_not.mpr rfl)
    simpa using h₁.trans h₂.symm
  apply infinite_range_of_injective hi
  apply (hf (vertex 0)).subset
  rintro _ ⟨n, rfl⟩
  exact ((hv _ (W n).property).1 _ _ (hw n)).1

/-- The first level contains infinitely many bridges without an accumulation point. -/
theorem not_limitPointCompact : ¬ ∀ S : Set Space, S.Infinite → ∃ x, AccPt x (𝓟 S) := by
  intro h
  let f (n : ℕ) := bridge 0 {n}
  have hi : Function.Injective f := by intro m n he; simpa [f] using he
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hi)
  have step (V : Set Space) (hv : IsOpen V) (hm : x ∈ V) : ∃ n, f n ∈ V ∧ f n ≠ x := by
    obtain ⟨_, ⟨hy, ⟨n, rfl⟩⟩, hn⟩ := accPt_iff_nhds.mp hx _ (hv.mem_nhds hm)
    exact ⟨n, hy, hn⟩
  cases x with
  | tip =>
    obtain ⟨n, hn, -⟩ := step _ (open_piece (N := 1) (P := fun _ _ ↦ True)
      (fun _ _ ↦ Eventually.of_forall fun _ _ ↦ trivial)) trivial
    exact (Nat.not_succ_le_zero 0) hn.1
  | vertex k =>
    obtain ⟨n, hn, -⟩ := step _ (open_vertex k) rfl
    cases hn
  | bridge k a =>
    obtain ⟨n, hn, he⟩ := step _ (open_span k a) (.inl rfl)
    exact he (by simpa [span, f] using hn)

/-- The first vertex with its outgoing bridges and the remaining tail are connected. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := by
  intro h
  let U := piece 1 (fun _ _ ↦ True)
  have hc : IsPreconnected Uᶜ := by
    have aux (V : Set Space) (hv : IsOpen V) (hm : (Uᶜ ∩ V).Nonempty) : vertex 0 ∈ V := by
      obtain ⟨x, hx, hy⟩ := hm
      cases x with
      | tip => exact (hx trivial).elim
      | vertex n =>
        have he : n = 0 := Nat.eq_zero_of_not_pos hx
        exact he ▸ hy
      | bridge n a =>
        have he : n = 0 := Nat.eq_zero_of_not_pos (fun hn ↦ hx ⟨hn, trivial⟩)
        subst n
        exact (hv.1 _ _ hy).1
    exact fun V W hv hw _ hV hW ↦ ⟨vertex 0, Nat.not_succ_le_zero 0, aux V hv hV, aux W hw hW⟩
  have hu : IsPreconnected U := piece_preconnected fun _ _ ↦ ⟨∅, trivial⟩
  rcases h.partition_subsingleton U Uᶜ hu hc disjoint_compl_right (union_compl_self _) with hh | hh
  · exact (show tip ≠ vertex 1 by simp)
      (hh (show tip ∈ U from trivial) (show vertex 1 ∈ U from Nat.le_refl 1))
  exact (show vertex 0 ≠ bridge 0 ∅ by simp)
    (hh (show vertex 0 ∈ Uᶜ from Nat.not_succ_le_zero 0)
      (show bridge 0 ∅ ∈ Uᶜ from fun h ↦ Nat.not_succ_le_zero _ h.1))

/-- A decreasing countable local base would allow a convergent choice of bridges. -/
theorem not_firstCountable : ¬ FirstCountableTopology Space := by
  classical
  intro _
  obtain ⟨U, hu⟩ := (𝓝 tip).exists_antitone_basis
  have he (k : ℕ) : ∀ᶠ n in atTop, ∃ a, bridge n a ∈ U k := by
    obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp (hu.mem k)
    exact (eventual_bridge ho ht).mono fun n ⟨a, ha⟩ ↦ ⟨a, hv ha⟩
  let I (n : ℕ) := (Finset.range (n + 1)).filter fun k ↦ ∃ a, bridge n a ∈ U k
  have pick (n : ℕ) : ∃ a, ∀ k ∈ I n, bridge n a ∈ U k := by
    by_cases h : (I n).Nonempty
    · obtain ⟨a, ha⟩ := (Finset.mem_filter.mp ((I n).max'_mem h)).2
      exact ⟨a, fun k hk ↦ hu.antitone (Finset.le_max' _ _ hk) ha⟩
    exact ⟨∅, fun k hk ↦ (h ⟨k, hk⟩).elim⟩
  choose f hf using pick
  refine no_selection f (tendsto_def.mpr fun V hv ↦ ?_)
  obtain ⟨k, hk⟩ := hu.mem_iff.mp hv
  filter_upwards [he k, eventually_ge_atTop k] with n hn hn'
  exact hk (hf n k (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le hn'), hn⟩))

end TopologyByExample.SelectorLadder
