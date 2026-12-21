/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.CayleyExamples
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-!
# Cyclic components and discontinuous inversion

Add a limit point to a sequence of connected metric spaces with cyclic symmetry groups.
In the component of order n + 2 the vertices have radii 1/(n+2), ..., 1. A forward
rotation increases radius by at most 1/(n+2), while its inverse sends the first vertex
to the last. A homeomorphism must be supported on finitely many components.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CyclicComponentInversion

private abbrev Z (n : ℕ) := ZMod (n + 2)

private structure Piece (n : ℕ) where
  X : Type
  top : TopologicalSpace X
  met : MetrizableSpace X
  conn : PreconnectedSpace X
  o : X
  act : Z n ≃ (X ≃ₜ X)
  add : ∀ a b x, act a (act b x) = act (a + b) x
  zero : ∀ x, act 0 x = x
  free : Injective (fun a ↦ act a o)

attribute [local instance] Piece.top Piece.met Piece.conn

open Cayley in
private def block (n : ℕ) : Piece n := by
  let G := Multiplicative (Z n)
  letI : Fact (1 < n + 2) := ⟨by omega⟩
  let a := (Multiplicative.ofAdd (α := Z n)).trans
    (Equiv.ofBijective _ (shift_bijective G 0 ℕ false))
  refine ⟨Space G 0 ℕ false, inferInstance, metrizable G 0 ℕ, connected G 0 ℕ false,
    origin G 0 ℕ false, a, fun b c x ↦ (shift_mul G 0 ℕ false _ _ x).symm,
    shift_one G 0 ℕ false, ?_⟩
  intro i j h
  change shift G 0 ℕ false (Multiplicative.ofAdd i) (origin G 0 ℕ false) =
    shift G 0 ℕ false (Multiplicative.ofAdd j) (origin G 0 ℕ false) at h
  rw [shift_origin, shift_origin] at h
  exact Multiplicative.ofAdd.injective
    (Sum.inl_injective ((graph G 0 ℕ false).vertex_injective h))

namespace Piece

variable {n : ℕ} (p : Piece n)

private theorem separator : ∃ f : C(p.X, ℝ), f p.o = 0 ∧
    (∀ a ≠ 0, f (p.act a p.o) = 1) ∧ ∀ x, 0 ≤ f x := by
  let S := (fun a ↦ p.act a p.o) '' ({0} : Set (Z n))ᶜ
  have hd : Disjoint {p.o} S := by
    rw [disjoint_singleton_left]
    rintro ⟨a, ha, h⟩
    exact ha (p.free (h.trans (p.zero p.o).symm))
  obtain ⟨f, h, k, hf⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    (Set.toFinite S).isClosed hd
  exact ⟨f, h (mem_singleton _), fun a ha ↦ k ⟨a, ha, rfl⟩, fun x ↦ (hf x).1⟩

private def price (a : Z n) : ℝ := ((a.val : ℝ) + 1) / (n + 2)

private def cost (a : Z n) (x : p.X) : ℝ :=
  p.separator.choose (p.act (-a) x) + price a

private def r (x : p.X) : ℝ :=
  Finset.univ.inf' Finset.univ_nonempty (fun a ↦ p.cost a x)

private theorem cont : Continuous p.r :=
  Continuous.finset_inf'_apply (f := p.cost) Finset.univ_nonempty fun a _ ↦
    (p.separator.choose.continuous.comp (p.act (-a)).continuous).add continuous_const

private theorem vertex (a : Z n) : p.r (p.act a p.o) = price a := by
  have he : p.cost a (p.act a p.o) = price a := by
    rw [cost, p.add, neg_add_cancel, p.zero, p.separator.choose_spec.1, zero_add]
  refine le_antisymm ((Finset.inf'_le _ (Finset.mem_univ a)).trans he.le) ?_
  apply Finset.le_inf'
  intro b _
  by_cases hab : b = a
  · exact hab ▸ he.ge
  rw [cost, p.add, p.separator.choose_spec.2.1 _ (by
    intro h
    exact hab (neg_add_eq_zero.mp h))]
  have h1 : price a ≤ 1 := by
    rw [price, div_le_one (by positivity)]
    exact_mod_cast a.val_lt
  exact h1.trans (le_add_of_nonneg_right (by unfold price; positivity))

private theorem step (x : p.X) : p.r (p.act 1 x) ≤ p.r x + 1 / (n + 2) := by
  obtain ⟨a, _, ha⟩ := (Finset.inf'_le_iff Finset.univ_nonempty).mp
    (show p.r x ≤ p.r x from le_rfl)
  refine (Finset.inf'_le _ (Finset.mem_univ (a + 1))).trans ?_
  change p.cost (a + 1) (p.act 1 x) ≤ _
  change p.cost a x ≤ _ at ha
  refine le_trans ?_ (add_le_add_left ha _)
  rw [cost, cost, p.add, show -(a + 1) + 1 = -a by abel, add_assoc]
  apply add_le_add_right
  rw [price, price, ← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  have h := ZMod.val_add_le a 1
  rw [ZMod.val_one'' (by omega)] at h
  exact_mod_cast (by omega : (a + 1).val + 1 ≤ a.val + 1 + 1)

end Piece

private abbrev B (n : ℕ) := (block n).X

private inductive X where
  | tip
  | put (n : ℕ) (x : B n)

open X

private abbrev Slots := ∀ n : ℕ, B n ⊕ Unit

private def slots : X → Slots
  | tip => fun _ ↦ .inr ()
  | put n x => update (fun _ ↦ .inr ()) n (.inl x)

private theorem slot_hit (n : ℕ) (x : B n) : slots (put n x) n = .inl x := by
  simp [slots]

private theorem slot_miss {n j : ℕ} (h : j ≠ n) (x : B n) :
    slots (put n x) j = .inr () := by
  simp [slots, h]

private def rad : X → ℝ
  | tip => 0
  | put n x => (block n).r x

private def code (x : X) : ℝ × Slots := (rad x, slots x)

private instance : TopologicalSpace X := induced code inferInstance

private theorem emb : IsEmbedding code := by
  apply IsEmbedding.induced
  rintro (_ | ⟨n, x⟩) (_ | ⟨m, y⟩) h
  · rfl
  · have he := congrArg (fun t ↦ t.2 m) h
    simp [code, slots] at he
  · have he := congrArg (fun t ↦ t.2 n) h
    simp [code, slots] at he
  · have he : slots (put n x) n = slots (put m y) n := congrArg (fun t ↦ t.2 n) h
    by_cases hn : n = m
    · subst m
      rw [slot_hit, slot_hit] at he
      rw [Sum.inl.inj he]
    rw [slot_hit, slot_miss hn] at he
    contradiction

private instance : MetrizableSpace X := emb.metrizableSpace

private theorem proj (n : ℕ) : Continuous (fun x ↦ slots x n) :=
  (continuous_apply n).comp emb.continuous.snd

private theorem put_emb (n : ℕ) : IsEmbedding (put n) := by
  have hc : Continuous (put n) := by
    apply emb.continuous_iff.mpr
    apply Continuous.prodMk (block n).cont
    apply continuous_pi
    intro j
    by_cases h : j = n
    · subst j
      simp only [slot_hit]
      exact continuous_inl
    simp only [slot_miss h]
    exact continuous_const
  apply IsEmbedding.of_comp hc (proj n)
  simp only [Function.comp_def, slot_hit]
  exact IsOpenEmbedding.inl.toIsEmbedding

private theorem clopen (n : ℕ) : IsClopen (range (put n)) := by
  have he : range (put n) = (fun x ↦ slots x n) ⁻¹' range Sum.inl := by
    ext x
    cases x with
    | tip => simp [slots]
    | put m y =>
      by_cases h : n = m
      · subst m
        simp [slot_hit]
      simp [slot_miss h, h]
  rw [he]
  exact isClopen_range_inl.preimage (proj n)

private theorem match_range (e : X ≃ₜ X) {n m : ℕ} {x : B n} {y : B m}
    (h : e (put n x) = put m y) : e '' range (put n) ⊆ range (put m) := by
  apply ((isPreconnected_range (put_emb n).continuous).image e
    e.continuous.continuousOn).subset_isClopen (clopen m)
  exact ⟨put m y, ⟨_, mem_range_self _, h⟩, mem_range_self _⟩

private theorem match_index (e : X ≃ₜ X) {n m : ℕ} {x : B n} {y : B m}
    (h : e (put n x) = put m y) : n = m := by
  have he : e '' range (put n) = range (put m) := by
    refine Subset.antisymm (match_range e h) fun z hz ↦ ?_
    exact ⟨e.symm z, match_range e.symm (e.symm_apply_eq.mpr h.symm)
      (mem_image_of_mem _ hz), e.apply_symm_apply z⟩
  let f : B n ≃ₜ B m := (put_emb n).toHomeomorph.trans
    ((e.isEmbedding.homeomorphImage _).trans
      ((Homeomorph.setCongr he).trans (put_emb m).toHomeomorph.symm))
  let a : Z n ≃ Z m := (block n).act.trans
    ((Homeomorph.conjEquiv f).trans (block m).act.symm)
  have hc := Fintype.card_congr a
  simp only [Z, ZMod.card] at hc
  omega

private theorem no_tip (e : X ≃ₜ X) {n : ℕ} (x : B n) : e (put n x) ≠ tip := by
  intro hx
  have he (y : B n) : e (put n y) = tip := by
    cases h : e (put n y) with
    | tip => rfl
    | put m z =>
      obtain ⟨w, hw⟩ := match_range e h (mem_image_of_mem e (mem_range_self x))
      rw [hx] at hw
      contradiction
  have : Fact (1 < n + 2) := ⟨by omega⟩
  exact one_ne_zero ((block n).free ((put_emb n).injective
    (e.injective ((he _).trans (he _).symm))) : (1 : Z n) = 0)

private theorem tip_eq (e : X ≃ₜ X) : e tip = tip := by
  cases h : e tip with
  | tip => rfl
  | put n x => exact (no_tip e.symm x (e.symm_apply_eq.mpr h.symm)).elim

private theorem stable (e : X ≃ₜ X) (n : ℕ) (z : X) :
    z ∈ range (put n) ↔ e z ∈ range (put n) := by
  cases z with
  | tip => simp [tip_eq]
  | put j x =>
    cases h : e (put j x) with
    | tip => exact (no_tip e x h).elim
    | put m y =>
      have := match_index e h
      subst m
      by_cases hn : n = j
      · subst j
        exact iff_of_true (mem_range_self _) (mem_range_self _)
      simp [hn]

private theorem rotates (e : X ≃ₜ X) (n : ℕ) :
    ∃ a : Z n, ∀ x, e (put n x) = put n ((block n).act a x) := by
  let g := (put_emb n).toHomeomorph
  let f := e.subtype (stable e n)
  let h := (g.trans f).trans g.symm
  refine ⟨(block n).act.symm h, fun x ↦ ?_⟩
  rw [Equiv.apply_symm_apply]
  exact congrArg Subtype.val (g.apply_symm_apply (f (g x))).symm

private def amount (e : X ≃ₜ X) (n : ℕ) : Z n := (rotates e n).choose

private theorem turn (e : X ≃ₜ X) (n : ℕ) (x : B n) :
    e (put n x) = put n ((block n).act (amount e n) x) := (rotates e n).choose_spec x

private theorem comm : AbelianHomeomorphismGroup X := by
  constructor
  intro e f
  apply Homeomorph.ext
  rintro (_ | ⟨n, x⟩)
  · change f (e tip) = e (f tip)
    simp [tip_eq]
  change f (e (put n x)) = e (f (put n x))
  simp only [turn, Piece.add, add_comm (amount f n)]

private theorem rad_cont : Continuous rad := emb.continuous.fst

private theorem to_tip {ι : Type} {l : Filter ι} {k : ι → ℕ} (hk : Tendsto k l atTop)
    (y : ∀ i, B (k i)) (hr : Tendsto (fun i ↦ (block (k i)).r (y i)) l (𝓝 0)) :
    Tendsto (fun i ↦ put (k i) (y i)) l (𝓝 tip) := by
  apply emb.tendsto_nhds_iff.mpr
  apply hr.prodMk_nhds
  apply tendsto_pi_nhds.mpr
  intro j
  exact (tendsto_const_nhds (x := Sum.inr (α := B j) ())).congr'
    ((hk.eventually (eventually_gt_atTop j)).mono fun i hi ↦ (slot_miss hi.ne (y i)).symm)

private def first (n : ℕ) : X := put n (block n).o

private theorem small :
    Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)

private theorem first_tendsto : Tendsto first atTop (𝓝 tip) := by
  apply to_tip tendsto_id (fun n ↦ (block n).o)
  convert small using 1
  funext n
  simpa [Piece.price, Piece.zero] using (block n).vertex 0

private theorem eventually_small (e : X ≃ₜ X) :
    ∀ᶠ n in atTop, Piece.price (amount e n) < 1 / 2 := by
  have ht := (rad_cont.tendsto _).comp ((e.continuous.tendsto _).comp first_tendsto)
  rw [tip_eq] at ht
  filter_upwards [ht.eventually (gt_mem_nhds (show rad tip < 1 / 2 by
    change (0 : ℝ) < 1 / 2
    norm_num))] with n hn
  change rad (e (put n (block n).o)) < _ at hn
  rwa [turn, rad, Piece.vertex] at hn

private theorem eventually_zero (e : X ≃ₜ X) : ∀ᶠ n in atTop, amount e n = 0 := by
  filter_upwards [eventually_small e, eventually_small e.symm] with n h k
  by_contra ha
  have hinv : amount e.symm n + amount e n = 0 := by
    apply (block n).free
    change (block n).act _ _ = (block n).act 0 _
    rw [← Piece.add, Piece.zero]
    apply (put_emb n).injective
    rw [← turn, ← turn, Homeomorph.symm_apply_apply]
  rw [eq_neg_of_add_eq_zero_left hinv, Piece.price] at k
  have : NeZero (amount e n) := ⟨ha⟩
  rw [ZMod.val_neg_of_ne_zero, Nat.cast_sub (amount e n).val_lt.le] at k
  rw [Piece.price] at h
  rw [div_lt_iff₀ (by positivity)] at h k
  push_cast at k
  linarith

private theorem count : CountableHomeomorphismGroup X := by
  classical
  let encode (e : X ≃ₜ X) : ℕ →₀ ℕ := Finsupp.ofSupportFinite
    (fun n ↦ (amount e n).val) (by
      obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_zero e)
      apply (finite_Iio N).subset
      intro n hn
      by_contra h
      exact hn (by simp [hN n (le_of_not_gt h)]))
  constructor
  apply Injective.countable (f := encode)
  intro e f h
  apply Homeomorph.ext
  rintro (_ | ⟨n, x⟩)
  · rw [tip_eq, tip_eq]
  have he : amount e n = amount f n := ZMod.val_injective _ (DFunLike.congr_fun h n)
  rw [turn, turn, he]

open Classical in
private def move (n : ℕ) (a : Z n) : X → X :=
  (range (put n)).piecewise
    (fun x ↦ put n ((block n).act a ((slots x n).elim id (fun _ ↦ (block n).o)))) id

open Classical in
private theorem move_here (n : ℕ) (a : Z n) (x : B n) :
    move n a (put n x) = put n ((block n).act a x) := by
  rw [move, piecewise_eq_of_mem _ _ _ (mem_range_self _), slot_hit]
  rfl

open Classical in
private theorem move_else {n : ℕ} (a : Z n) {x : X} (hx : x ∉ range (put n)) :
    move n a x = x := piecewise_eq_of_notMem _ _ _ hx

open Classical in
private theorem cont_move (n : ℕ) (a : Z n) : Continuous (move n a) := by
  apply Continuous.piecewise (by simp [(clopen n).frontier_eq]) _ continuous_id
  exact (put_emb n).continuous.comp (((block n).act a).continuous.comp
    ((continuous_id.sumElim continuous_const).comp (proj n)))

private theorem unmove {n : ℕ} {a b : Z n} (hab : b + a = 0) :
    LeftInverse (move n b) (move n a) := by
  intro x
  by_cases h : x ∈ range (put n)
  · obtain ⟨y, rfl⟩ := h
    rw [move_here, move_here, Piece.add, hab, Piece.zero]
  rw [move_else _ h, move_else _ h]

private def next (n : ℕ) : X ≃ₜ X :=
  ⟨⟨move n 1, move n (-1), unmove (neg_add_cancel _), unmove (add_neg_cancel _)⟩,
    cont_move _ _, cont_move _ _⟩

private theorem nonneg (n : ℕ) (x : B n) : 0 ≤ (block n).r x := by
  apply Finset.le_inf'
  intro a _
  exact add_nonneg ((block n).separator.choose_spec.2.2 _) (by unfold Piece.price; positivity)

private theorem forward {K U : Set X} (hk : IsCompact K) (hu : IsOpen U) (hs : K ⊆ U) :
    ∀ᶠ n in atTop, MapsTo (next n) K U := by
  by_contra hn
  have bad (i : ℕ) : ∃ n ≥ i, ∃ x : B n, put n x ∈ K ∧
      put n ((block n).act 1 x) ∉ U := by
    obtain ⟨n, hni, h⟩ := not_forall.mp (fun h ↦ hn (eventually_atTop.2 ⟨i, h⟩)) |>.imp
      (fun n h ↦ Classical.not_imp.mp h)
    unfold MapsTo at h
    push Not at h
    obtain ⟨x, hx, h⟩ := h
    change move n 1 x ∉ U at h
    by_cases hmem : x ∈ range (put n)
    · obtain ⟨y, rfl⟩ := hmem
      rw [move_here] at h
      exact ⟨n, hni, y, hx, h⟩
    rw [move_else _ hmem] at h
    exact (h (hs hx)).elim
  choose k hk' y hy hbad using bad
  obtain ⟨z, hz, φ, hφ, ht⟩ := hk.tendsto_subseq (x := fun i ↦ put (k i) (y i)) hy
  have hh : Tendsto (k ∘ φ) atTop atTop :=
    (tendsto_atTop_mono hk' tendsto_id).comp hφ.tendsto_atTop
  have he : z = tip := by
    cases z with
    | tip => rfl
    | put n x =>
      obtain ⟨i, hi, hi'⟩ := ((ht.eventually
        ((clopen n).isOpen.mem_nhds (mem_range_self x))).and
        (hh.eventually (eventually_gt_atTop n))).exists
      obtain ⟨u, hu'⟩ := hi
      exact (hi'.ne (congrArg (fun z ↦ match z with
        | tip => 0
        | put j _ => j) hu')).elim
  subst z
  have ht' : Tendsto (fun i ↦ (block (k (φ i))).r (y (φ i))) atTop (𝓝 0) :=
    (rad_cont.tendsto _).comp ht
  have hlim := to_tip hh (fun i ↦ (block (k (φ i))).act 1 (y (φ i)))
    (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      (by simpa only [zero_add] using! ht'.add (small.comp hh))
      (fun i ↦ nonneg _ _) (fun i ↦ Piece.step _ _))
  obtain ⟨i, hi⟩ := (hlim.eventually (hu.mem_nhds (hs hz))).exists
  exact hbad (φ i) hi

private theorem failure : ¬ CompactOpenHomeoGroup X := by
  intro hg
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hind : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hf : Tendsto next atTop (𝓝 (Homeomorph.refl X)) := by
    apply hind.tendsto_nhds_iff.mpr
    exact ContinuousMap.tendsto_nhds_compactOpen.mpr fun _ hk _ hu hs ↦ forward hk hu hs
  let U := rad ⁻¹' Iio 1
  have hu : IsOpen U := isOpen_Iio.preimage rad_cont
  have hs : insert tip (range first) ⊆ U := by
    rintro _ (rfl | ⟨n, rfl⟩)
    · exact zero_lt_one
    change (block n).r (block n).o < 1
    have he := (block n).vertex 0
    rw [Piece.zero, Piece.price, ZMod.val_zero] at he
    rw [he, div_lt_one (by positivity)]
    push_cast
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have ht := (hg.continuous_symm.tendsto _).comp hf
  obtain ⟨n, hn⟩ := (ContinuousMap.tendsto_nhds_compactOpen.mp
    (hind.tendsto_nhds_iff.mp ht) _ first_tendsto.isCompact_insert_range _ hu hs).exists
  have hm := hn (show first n ∈ insert tip (range first) from Or.inr (mem_range_self _))
  change rad (move n (-1) (put n (block n).o)) < 1 at hm
  rw [move_here, rad, Piece.vertex, Piece.price, ZMod.val_neg_one,
    div_lt_one (by positivity)] at hm
  push_cast at hm
  linarith

/-- The cyclic components give a metrizable example with abelian homeomorphism group
and discontinuous compact-open inversion. -/
public theorem op11504 : FrontierMined.HomeomorphismObstructionRowMUA11504 :=
  ⟨X, inferInstance, inferInstance, comm, failure, inferInstance⟩

/-- The same example has only countably many homeomorphisms. -/
public theorem op11524 : FrontierMined.HomeomorphismObstructionRowMUA11524 :=
  ⟨X, inferInstance, inferInstance, count, failure, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.CyclicComponentInversion
