/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SmallDenseCube
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Properties of the small dense subspace of a large Cantor cube

The points of `TopologyByExample.SmallDenseCube.Space` are functions on a Cantor cube, each
depending on finitely many binary coordinates and changing with each change on its top level.

## Main results

* The space has countable tightness, because the points are continuous functions on a compact space
  all of whose finite powers are compact.
* The space has exactly continuum many points.
* The space is metacompact: each point has a neighbourhood whose members depend on all its reals.
* The space is anticompact, meagre and not extremally disconnected.
* The space is not countably paracompact, since the closure of an open set depends on countably many
  arguments only.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter Cardinal

namespace TopologyByExample.SmallDenseCube

/-! ### Reals and levels of the points -/

/-- A finite set of reals for a point of the space. -/
noncomputable def reals (f : Space) : Finset ℝ := f.property.choose

/-- A top level for a point of the space. -/
noncomputable def level (f : Space) : ℕ := f.property.choose_spec.choose

/-- The pairs on which a point of the space depends. -/
noncomputable def supp (f : Space) : Finset (ℝ × ℕ) := reals f ×ˢ Finset.range (level f + 1)

/-- A point depends only on the pairs in its support. -/
theorem dependsOnly_supp (f : Space) : DependsOnly (supp f) f.val :=
  f.property.choose_spec.choose_spec.1

/-- A point changes with each change at its top pairs. -/
theorem flips_level (f : Space) {x : ℝ} (hx : x ∈ reals f) : Flips (x, level f) f.val :=
  f.property.choose_spec.choose_spec.2 x hx

/-- The first entry of a pair in the support is one of the reals of the point. -/
theorem fst_mem_reals {f : Space} {p : ℝ × ℕ} (hp : p ∈ supp f) : p.1 ∈ reals f :=
  (Finset.mem_product.1 hp).1

/-- Only finitely many points have all their top pairs in a given finite set. -/
theorem finite_top_subset (K : Finset (ℝ × ℕ)) :
    {f : Space | ∀ x ∈ reals f, (x, level f) ∈ K}.Finite := by
  classical
  let L := K.image Prod.fst ×ˢ Finset.range (K.sup Prod.snd + 1)
  refine Set.Finite.of_finite_image ((finite_dependsOnly L).subset ?_)
    (f := Subtype.val) Subtype.val_injective.injOn
  rintro _ ⟨f, hf, rfl⟩ s t h
  refine dependsOnly_supp f s t fun p hp ↦ h p ?_
  obtain ⟨hx, hi⟩ := Finset.mem_product.1 hp
  have hK := hf _ hx
  have hl : level f ≤ K.sup Prod.snd := Finset.le_sup (f := Prod.snd) hK
  have := Finset.mem_range.1 hi
  exact Finset.mk_mem_product (Finset.mem_image.2 ⟨_, hK, rfl⟩)
    (Finset.mem_range.2 (by omega))

/-- The argument with the single value `true` at `p`. -/
noncomputable def single (p : ℝ × ℕ) : Coord := flip p fun _ ↦ false

open Classical in
/-- The points that agree with `f` at zero and at the single arguments for its top pairs. -/
def core (f : Space) : Set Space :=
  {g | ∀ s ∈ insert (fun _ ↦ false) ((reals f).image fun x ↦ single (x, level f)),
    g.val s = f.val s}

/-- Each point lies in its own neighbourhood `core f`. -/
theorem mem_core (f : Space) : f ∈ core f := fun _ _ ↦ rfl

/-- Agreement with a point at finitely many arguments is an open condition. -/
theorem isOpen_agree (f : Space) (S : Finset Coord) :
    IsOpen {g : Space | ∀ s ∈ S, g.val s = f.val s} :=
  isOpen_iff_mem_nhds.2 fun _ hg ↦ mem_nhds_iff.2 ⟨S, fun _ hh s hs ↦ (hh s hs).trans (hg s hs)⟩

/-- The set `core f` is open. -/
theorem isOpen_core (f : Space) : IsOpen (core f) := by
  classical
  exact isOpen_agree f (insert (fun _ ↦ false) ((reals f).image fun x ↦ single (x, level f)))

/-- Members of the neighbourhood `core f` depend on all top pairs of `f`. -/
theorem top_mem_supp {f g : Space} (h : g ∈ core f) {x : ℝ} (hx : x ∈ reals f) :
    (x, level f) ∈ supp g := by
  classical
  by_contra hn
  simp only [core, mem_ofPred_eq] at h
  have h1 := h _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hx))
  have h0 := h _ (Finset.mem_insert_self _ _)
  have he := dependsOnly_supp g (single (x, level f)) (fun _ ↦ false) fun q hq ↦
    flip_apply_ne (fun e : q = (x, level f) ↦ hn (e ▸ hq)) _
  rw [h1, h0, single, flips_level f hx] at he
  simp at he

/-- The neighbourhoods `core f` form a point-finite family. -/
theorem finite_core (g : Space) : {f | g ∈ core f}.Finite := by
  refine (finite_top_subset (supp g)).subset fun f hf ↦ ?_
  rw [mem_ofPred_eq] at hf ⊢
  exact fun x hx ↦ top_mem_supp hf hx

/-- Every open cover has a point-finite open refinement. -/
theorem metacompactSpace : MetacompactSpace Space := by
  refine ⟨fun U hU hc ↦ ?_⟩
  choose u hu hfu using fun f : Space ↦ mem_sUnion.1 (hc.symm ▸ mem_univ f)
  refine ⟨range fun f ↦ core f ∩ u f, ?_, ?_, fun g ↦ ?_, ?_⟩
  · rintro _ ⟨f, rfl⟩
    exact (isOpen_core f).inter (hU _ (hu f))
  · exact eq_univ_of_forall fun f ↦ ⟨_, ⟨f, rfl⟩, mem_core f, hfu f⟩
  · refine Set.Finite.of_finite_image (((finite_core g).image fun f ↦ core f ∩ u f).subset ?_)
      (f := Subtype.val) Subtype.val_injective.injOn
    rintro _ ⟨⟨_, f, rfl⟩, hg, rfl⟩
    exact ⟨f, hg.1, rfl⟩
  · rintro _ ⟨f, rfl⟩
    exact ⟨u f, hu f, inter_subset_right⟩

/-! ### Category -/

/-- The points with at most `m` reals form a closed nowhere dense set. -/
theorem isNowhereDense_card_le (m : ℕ) : IsNowhereDense {f : Space | (reals f).card ≤ m} := by
  classical
  have hmono {f g : Space} (h : g ∈ core f) : (reals f).card ≤ (reals g).card :=
    Finset.card_le_card fun x hx ↦ fst_mem_reals (top_mem_supp h hx)
  have hc : IsClosed {f : Space | (reals f).card ≤ m} := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun f hf ↦ ?_)
    filter_upwards [(isOpen_core f).mem_nhds (mem_core f)] with g hg hgm
    exact hf ((hmono hg).trans hgm)
  rw [IsNowhereDense, hc.closure_eq, eq_empty_iff_forall_notMem]
  intro f hf
  obtain ⟨S, hS⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hf)
  obtain ⟨F, n, g, hg, hF, hv⟩ := exists_twisted S f.val (m + 1)
  have h : (reals ⟨g, F, n, hg⟩).card ≤ m := hS ⟨g, F, n, hg⟩ hv
  have hs : F ⊆ reals ⟨g, F, n, hg⟩ := fun x hx ↦
    fst_mem_reals (f := ⟨g, F, n, hg⟩) ((hg.2 x hx).mem (dependsOnly_supp ⟨g, F, n, hg⟩))
  exact absurd (hF.trans ((Finset.card_le_card hs).trans h)) (by omega)

/-- The space is meagre in itself. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Space) := by
  rw [not_not]
  have : (univ : Set Space) = ⋃ m : ℕ, {f : Space | (reals f).card ≤ m} :=
    (iUnion_eq_univ_iff.2 fun f ↦ ⟨_, le_refl (reals f).card⟩).symm
  rw [this]
  exact isMeagre_iUnion fun m ↦ (isNowhereDense_card_le m).isMeagre

/-! ### Compact sets -/

/-- A sequence of points, each with a top pair outside the supports of the earlier ones, has no
cluster point. -/
theorem not_mapClusterPt {u : ℕ → Space} {q : ℕ → ℝ × ℕ} (hq : ∀ k, Flips (q k) (u k).val)
    (hn : ∀ i j, i < j → q j ∉ supp (u i)) (h : Space) : ¬MapClusterPt h atTop u := by
  classical
  have hqs (k) : q k ∈ supp (u k) := (hq k).mem (dependsOnly_supp (u k))
  have hinj : Injective q := by
    intro i j e
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hn i j h (e ▸ hqs i)
    · exact hn j i h (e ▸ hqs j)
  obtain ⟨m, hm⟩ : ∃ m, ∀ k ≥ m, q k ∉ supp h := by
    have := ((supp h).finite_toSet.preimage hinj.injOn).bddAbove
    obtain ⟨b, hb⟩ := this
    exact ⟨b + 1, fun k hk hs ↦ absurd (hb hs) (by simpa using hk)⟩
  let v := h.val fun _ ↦ false
  let C (k : ℕ) : Set Coord := {s | h.val s = v} ∩ {s | ∀ i, m ≤ i → i < k → (u i).val s = !v}
  have hcl (f : Space) (b : Bool) : IsClosed {s | f.val s = b} := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun s hs ↦ ?_)
    have : ∀ᶠ t in 𝓝 s, ∀ p ∈ supp f, t p = s p :=
      (Finset.eventually_all _).2 fun p _ ↦
        (continuous_apply p).continuousAt.eventually_mem
          ((isOpen_discrete {s p}).mem_nhds rfl)
    exact this.mono fun t ht e ↦ hs ((dependsOnly_supp f _ _ ht).symm.trans e)
  have hC (k) : IsClosed (C k) := by
    refine (hcl h v).inter ?_
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ hcl (u i) _
  have hne (k) : (C k).Nonempty := by
    induction k with
    | zero => exact ⟨fun _ ↦ false, rfl, fun i _ hi ↦ absurd hi (by omega)⟩
    | succ k ih =>
      obtain ⟨s, hs, hsu⟩ := ih
      by_cases hk : m ≤ k ∧ (u k).val s ≠ !v
      · refine ⟨flip (q k) s, ?_, fun i hmi hi ↦ ?_⟩
        · exact (dependsOnly_supp h _ _ fun p hp ↦
            flip_apply_ne (fun e : p = q k ↦ hm k hk.1 (e ▸ hp)) _).trans hs
        · rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
          · exact (dependsOnly_supp (u i) _ _ fun p hp ↦
              flip_apply_ne (fun e : p = q k ↦ hn i k hi (e ▸ hp)) _).trans (hsu i hmi hi)
          · rw [hq i s]
            simpa using hk.2
      · refine ⟨s, hs, fun i hmi hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
        · exact hsu i hmi hi
        · by_contra hne
          exact hk ⟨hmi, hne⟩
  obtain ⟨s, hs⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed C
    (fun k s hs ↦ ⟨hs.1, fun i hmi hi ↦ hs.2 i hmi (hi.trans k.lt_succ_self)⟩) hne
    (hC 0).isCompact hC
  intro hc
  have hU : {g : Space | ∀ t ∈ ({s} : Finset Coord), g.val t = h.val t} ∈ 𝓝 h :=
    (isOpen_agree h {s}).mem_nhds fun _ _ ↦ rfl
  obtain ⟨k, hk, hks⟩ := ((mapClusterPt_iff_frequently.1 hc) _ hU).forall_exists_of_atTop m
  have h1 := (mem_iInter.1 hs (k + 1)).2 k hk k.lt_succ_self
  have h2 := (mem_iInter.1 hs 0).1
  have h3 := hks s (Finset.mem_singleton_self s)
  rw [h1, h2] at h3
  simp at h3

/-- Every compact set of the space is finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  classical
  refine ⟨fun K hK ↦ by_contra fun hinf ↦ ?_⟩
  obtain ⟨w, hw, hr⟩ := exists_seq_of_forall_finset_exists
    (fun r : Space × (ℝ × ℕ) ↦ r.1 ∈ K ∧ Flips r.2 r.1.val)
    (fun r r' ↦ r'.2 ∉ supp r.1) fun s _ ↦ by
      obtain ⟨f, hfK, hf⟩ := (Set.Infinite.sdiff hinf
        (finite_top_subset (s.biUnion fun r ↦ supp r.1))).nonempty
      simp only [mem_ofPred_eq, not_forall] at hf
      obtain ⟨x, hx, hxs⟩ := hf
      exact ⟨(f, x, level f), ⟨hfK, flips_level f hx⟩, fun r hr h ↦
        hxs (Finset.mem_biUnion.2 ⟨r, hr, h⟩)⟩
  obtain ⟨h, -, hc⟩ := hK.exists_mapClusterPt (f := atTop) (u := fun k ↦ (w k).1)
    (tendsto_principal.2 (.of_forall fun k ↦ (hw k).1))
  exact not_mapClusterPt (fun k ↦ (hw k).2) hr h hc

/-! ### Countable tightness -/

/-- Every point in the closure of a set is in the closure of a countable subset. -/
theorem countablyTightSpace : CountablyTightSpace Space := by
  classical
  refine ⟨fun A f hf ↦ ?_⟩
  have hcont (g : Space) : Continuous g.val := by
    refine continuous_iff_continuousAt.2 fun s ↦ ?_
    have : ∀ᶠ t in 𝓝 s, ∀ p ∈ supp g, t p = s p :=
      (Finset.eventually_all _).2 fun p _ ↦
        (continuous_apply p).continuousAt.eventually_mem
          ((isOpen_discrete {s p}).mem_nhds rfl)
    exact tendsto_nhds_of_eventually_eq (this.mono fun t ht ↦ dependsOnly_supp g _ _ ht)
  have key (n : ℕ) : ∃ B : Set Space, B.Finite ∧ B ⊆ A ∧
      ∀ s : Fin n → Coord, ∃ g ∈ B, ∀ i, g.val (s i) = f.val (s i) := by
    let O (g : A) : Set (Fin n → Coord) := {s | ∀ i, g.val.val (s i) = f.val (s i)}
    have hO (g : A) : IsOpen (O g) := by
      simp only [O, ofPred_forall]
      exact isOpen_iInter_of_finite fun i ↦ (isOpen_discrete {p : Bool × Bool | p.1 = p.2}).preimage
        (((hcont g).comp (continuous_apply i)).prodMk ((hcont f).comp (continuous_apply i)))
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover O hO fun s _ ↦ by
      obtain ⟨g, hg, hgA⟩ := mem_closure_iff_nhds.1 hf _
        ((isOpen_agree f (Finset.univ.image s)).mem_nhds fun _ _ ↦ rfl)
      exact mem_iUnion.2 ⟨⟨g, hgA⟩, fun i ↦
        hg _ (Finset.mem_image_of_mem s (Finset.mem_univ i))⟩
    refine ⟨Subtype.val '' (t : Set A), t.finite_toSet.image _, ?_, fun s ↦ ?_⟩
    · rintro _ ⟨g, -, rfl⟩
      exact g.property
    · obtain ⟨g, hg, hs⟩ := mem_iUnion₂.1 (ht (mem_univ s))
      exact ⟨g, ⟨g, hg, rfl⟩, hs⟩
  choose B hB hBA h using key
  refine ⟨⋃ n, B n, iUnion_subset hBA, countable_iUnion fun n ↦ (hB n).countable, ?_⟩
  refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
  obtain ⟨S, hS⟩ := mem_nhds_iff.1 hU
  obtain ⟨g, hg, hgs⟩ := h S.card fun i ↦ (S.equivFin.symm i).val
  refine ⟨g, hS g fun s hs ↦ ?_, mem_iUnion.2 ⟨_, hg⟩⟩
  simpa using hgs (S.equivFin ⟨s, hs⟩)

/-! ### Extremal disconnectedness -/

/-- Two disjoint open sets have a common closure point. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  classical
  intro hE
  have : Infinite Coord := by
    rw [← aleph0_le_mk_iff, mk_coord]
    exact aleph0_le_continuum.trans (cantor _).le
  let a := Infinite.natEmbedding Coord
  let W (n : ℕ) : Set Space := {g | (∀ i < n, g.val (a i) = false) ∧ g.val (a n) = true}
  have hW (n) : IsOpen (W n) := by
    refine isOpen_iff_mem_nhds.2 fun g hg ↦ mem_nhds_iff.2
      ⟨(Finset.range (n + 1)).image a, fun g' h ↦ ⟨fun i hi ↦ ?_, ?_⟩⟩
    · rw [h _ (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), hg.1 i hi]
    · rw [h _ (Finset.mem_image_of_mem _ (Finset.mem_range.2 (by omega))), hg.2]
  let z : Space := ⟨fun _ ↦ false, ∅, 0, fun _ _ _ ↦ rfl, by simp⟩
  have hz (e : ℕ → ℕ) (he : Injective e) : z ∈ closure (⋃ n, W (e n)) := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨S, hS⟩ := mem_nhds_iff.1 hU
    obtain ⟨n, hn⟩ := (S.finite_toSet.preimage (a.injective.comp he).injOn).exists_notMem
    obtain ⟨g, hg⟩ := exists_eqOn (S ∪ (Finset.range (e n + 1)).image a) fun s ↦
      decide (s = a (e n))
    refine ⟨g, hS g fun s hs ↦ ?_, mem_iUnion.2 ⟨n, fun i hi ↦ ?_, ?_⟩⟩
    · rw [hg s (Finset.mem_union_left _ hs)]
      exact decide_eq_false fun h : s = a (e n) ↦ hn (by simpa [← h] using hs)
    · rw [hg _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _
        (Finset.mem_range.2 (by omega))))]
      exact decide_eq_false fun h ↦ hi.ne (a.injective h)
    · rw [hg _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _
        (Finset.mem_range.2 (by omega))))]
      exact decide_eq_true rfl
  have hd : Disjoint (⋃ n, W (2 * n)) (⋃ n, W (2 * n + 1)) := by
    refine Set.disjoint_left.2 fun g hg hg' ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 hg
    obtain ⟨j, hj⟩ := mem_iUnion.1 hg'
    rcases lt_or_gt_of_ne (show 2 * i ≠ 2 * j + 1 by omega) with h | h
    · simpa [hi.2] using hj.1 _ h
    · simpa [hj.2] using hi.1 _ h
  exact Set.disjoint_left.1 (hE.disjoint_closure_of_disjoint_isOpen hd
    (isOpen_iUnion fun n ↦ hW _) (isOpen_iUnion fun n ↦ hW _))
    (hz (fun n ↦ 2 * n) fun i j h ↦ by simpa using h)
    (hz (fun n ↦ 2 * n + 1) fun i j h ↦ by simpa using h)

/-! ### Countable paracompactness -/

/-- The closure of an open set depends on countably many arguments: for an open set `U` there is a
countable set `J` such that a point that agrees on every finite part of `J` with some member of `U`
lies in the closure of `U`. -/
theorem exists_countable_control {U : Set Space} (hU : IsOpen U) :
    ∃ J : Set Coord, J.Countable ∧ ∀ x : Space,
      (∀ S : Finset Coord, ↑S ⊆ J → ∃ y ∈ U, ∀ s ∈ S, y.val s = x.val s) → x ∈ closure U := by
  classical
  let P (V : Set Space) (S : Finset Coord) : Prop :=
    ∃ h ∈ V, V ⊆ U ∧ ∀ g : Space, g ∈ V ↔ ∀ s ∈ S, g.val s = h.val s
  obtain ⟨M, hM⟩ := zorn_subset
    {M : Set (Set Space) | (∀ V ∈ M, IsOpen V ∧ ∃ S, P V S) ∧ M.PairwiseDisjoint id}
    fun c hc hchain ↦ ⟨⋃₀ c, ⟨fun V ⟨N, hN, hV⟩ ↦ (hc hN).1 V hV,
      (pairwiseDisjoint_sUnion hchain.directedOn).2 fun N hN ↦ (hc hN).2⟩,
      fun N hN ↦ subset_sUnion_of_mem hN⟩
  have hcount : M.Countable := ccc M (fun V hV ↦ ⟨(hM.prop.1 V hV).1,
    (hM.prop.1 V hV).2.elim fun _ ⟨h, hh, _⟩ ↦ ⟨h, hh⟩⟩) hM.prop.2
  choose! T hT using fun V hV ↦ (hM.prop.1 V hV).2
  refine ⟨⋃ V ∈ M, (T V : Set Coord), hcount.biUnion fun V _ ↦ (T V).countable_toSet,
    fun x hx ↦ mem_closure_iff_nhds.2 fun N hN ↦ ?_⟩
  obtain ⟨S, hS⟩ := mem_nhds_iff.1 hN
  obtain ⟨y, hy, hyx⟩ := hx (S.filter (· ∈ ⋃ V ∈ M, (T V : Set Coord)))
    fun s hs ↦ (Finset.mem_filter.1 hs).2
  -- a member of the family meets the set of the points of `U` that agree with `y` there
  obtain ⟨V, hVM, h, hhV, hhy⟩ : ∃ V ∈ M, ∃ h ∈ V,
      ∀ s ∈ S.filter (· ∈ ⋃ V ∈ M, (T V : Set Coord)), h.val s = y.val s := by
    by_contra! hno
    obtain ⟨R, hR⟩ := mem_nhds_iff.1 ((hU.inter (isOpen_agree y
      (S.filter (· ∈ ⋃ V ∈ M, (T V : Set Coord))))).mem_nhds ⟨hy, fun _ _ ↦ rfl⟩)
    let W : Set Space := {g | ∀ s ∈ R, g.val s = y.val s}
    have hyW : y ∈ W := fun _ _ ↦ rfl
    have hWM : W ∈ M := by
      refine hM.le_of_ge (y := insert W M) ⟨?_, ?_⟩ (subset_insert _ _) (mem_insert _ _)
      · rintro V (rfl | hV)
        · exact ⟨isOpen_agree y R, R, y, hyW, fun g hg ↦ (hR g hg).1, fun g ↦ Iff.rfl⟩
        · exact hM.prop.1 V hV
      · refine hM.prop.2.insert fun V hV _ ↦ Set.disjoint_left.2 fun g hg hgV ↦ ?_
        obtain ⟨s, hs, hne⟩ := hno V hV g hgV
        exact hne ((hR g hg).2 s hs)
    obtain ⟨s, hs, hne⟩ := hno W hWM y hyW
    exact hne rfl
  obtain ⟨h', -, hVU, hV⟩ := hT V hVM
  obtain ⟨z, hz⟩ := exists_eqOn (T V ∪ S) fun s ↦ if s ∈ T V then h'.val s else x.val s
  have hzV : z ∈ V := (hV z).2 fun s hs ↦ by
    rw [hz s (Finset.mem_union_left _ hs), ite_eq_left hs]
  refine ⟨z, hS z fun s hs ↦ ?_, hVU hzV⟩
  rw [hz s (Finset.mem_union_right _ hs)]
  split_ifs with h1
  · have hsJ : s ∈ S.filter (· ∈ ⋃ V ∈ M, (T V : Set Coord)) :=
      Finset.mem_filter.2 ⟨hs, mem_iUnion₂.2 ⟨V, hVM, h1⟩⟩
    rw [← (hV h).1 hhV s h1, hhy s hsJ, hyx s hsJ]
  · rfl

/-- Distinct reals indexed by the countable ordinals. -/
noncomputable def index : OmegaOne ↪ ℝ := by
  refine Classical.choice (Cardinal.lift_mk_le'.1 ?_)
  rw [Cardinals.Standard.mk_omegaOne, mk_real]
  simpa using aleph_one_le_continuum

/-- The point `s ↦ s (x, 0)`. -/
noncomputable def eval (x : ℝ) : Space :=
  ⟨fun s ↦ s (x, 0), {x}, 0, fun s t h ↦ h _ (by simp), fun y hy s ↦ by
    obtain rfl := Finset.mem_singleton.1 hy
    exact flip_apply_self _ _⟩

/-- The space has continuum many points. -/
theorem mk_eq_continuum : #Space = 𝔠 := by
  refine small.antisymm (mk_real ▸ mk_le_of_injective (f := eval) fun x y h ↦ ?_)
  simpa [eval, eq_comm] using congrFun (congrArg Subtype.val h) fun p ↦ decide (p = (x, 0))

/-- The point `s ↦ s (x, 0) + (s (x, 1) + s (y, 1))`, for distinct reals `x` and `y`. -/
noncomputable def pair (x y : ℝ) (hxy : x ≠ y) : Space :=
  ⟨fun s ↦ s (x, 0) ^^ (s (x, 1) ^^ s (y, 1)), {x, y}, 1, fun s t h ↦ by
      simp only
      rw [h (x, 0) (by simp), h (x, 1) (by simp), h (y, 1) (by simp)], fun z hz s ↦ by
    have h0 (w : ℝ) : flip (z, 1) s (w, 0) = s (w, 0) := flip_apply_ne (by simp) _
    rcases Finset.mem_insert.1 hz with rfl | hz
    · simp only [h0]
      rw [flip_apply_self, flip_apply_ne (by simpa using hxy.symm)]
      simp
    · obtain rfl := Finset.mem_singleton.1 hz
      simp only [h0]
      rw [flip_apply_self, flip_apply_ne (by simpa using hxy)]
      simp⟩

/-- The two reals are determined by the point. -/
theorem pair_inj {x y x' y' : ℝ} {h : x ≠ y} {h' : x' ≠ y'} (he : pair x y h = pair x' y' h') :
    x = x' ∧ y = y' := by
  have hv (s : Coord) := congrFun (congrArg Subtype.val he) s
  have h1 : x' = x := by simpa [pair] using hv fun p ↦ decide (p = (x, 0))
  subst h1
  have h2 := hv fun p ↦ decide (p = (y, 1))
  simp only [pair] at h2
  exact ⟨rfl, by simpa [h, h.symm, eq_comm] using h2⟩

/-- Every set of points of the form `pair x y` is closed. -/
theorem isClosed_pairs (A : Set Space) (hA : ∀ f ∈ A, ∃ x y h, f = pair x y h) : IsClosed A := by
  classical
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun h hh ↦ ?_)
  let s₀ : Coord := fun _ ↦ false
  let t (i : ℕ) : Coord := fun p ↦ decide (p.1 ∉ reals h ∧ p.2 = i)
  have ht (i) : h.val (t i) = h.val s₀ := dependsOnly_supp h _ _ fun p hp ↦ by
    simp [t, s₀, fst_mem_reals hp]
  have hN := (isOpen_agree h {s₀, t 0, t 1}).mem_nhds fun _ _ ↦ rfl
  -- only finitely many of the points lie in this neighbourhood
  let Q (r : ℝ × ℝ) : Set Space := {f | ∃ h, f = pair r.1 r.2 h}
  have hQ (r) : (Q r).Subsingleton := by
    rintro _ ⟨_, rfl⟩ _ ⟨_, rfl⟩
    rfl
  have hfin : (⋃ r ∈ reals h ×ˢ reals h, Q r).Finite :=
    (reals h ×ˢ reals h).finite_toSet.biUnion fun r _ ↦ (hQ r).finite
  filter_upwards [hN, (hfin.subset (inter_subset_right (s := A))).isClosed.isOpen_compl.mem_nhds
    fun hm ↦ hh hm.1] with f hf hf' hfA
  obtain ⟨x, y, hxy, rfl⟩ := hA f hfA
  refine hf' ⟨hfA, ?_⟩
  have h0 := hf s₀ (by simp)
  have h1 := (hf (t 0) (by simp)).trans ((ht 0).trans h0.symm)
  have h2 := (hf (t 1) (by simp)).trans ((ht 1).trans h0.symm)
  simp only [pair, t, s₀] at h1 h2
  have hx : x ∈ reals h := by simpa using h1
  have hy : y ∈ reals h := by simpa [hx] using h2
  exact mem_iUnion₂.2 ⟨(x, y), Finset.mk_mem_product hx hy, hxy, rfl⟩

/-- For countably many arguments there is a countable ordinal that no finite part of them separates
from all but finitely many of the smaller ordinals. -/
theorem exists_infinite_agree {J : Set Coord} (hJ : J.Countable) : ∃ a : OmegaOne,
    ∀ S : Finset Coord, ↑S ⊆ J →
      {b | b < a ∧ ∀ s ∈ S, s (index b, 1) = s (index a, 1)}.Infinite := by
  classical
  by_contra! hno
  let B (S : Finset Coord) (a : OmegaOne) : Set OmegaOne :=
    {b | b < a ∧ ∀ s ∈ S, s (index b, 1) = s (index a, 1)}
  have hS (S : Finset Coord) : {a | (B S a).Finite}.Countable := by
    refine MapsTo.countable_of_injOn (t := univ) (f := fun a ↦
      ((fun s : S ↦ s.val (index a, 1)), (B S a).ncard)) (fun _ _ ↦ mem_univ _) ?_
      (countable_univ (α := (S → Bool) × ℕ))
    have key {a b : OmegaOne} (hb : (B S b).Finite) (h : a < b)
        (hs : ∀ s ∈ S, s (index a, 1) = s (index b, 1)) : (B S a).ncard < (B S b).ncard :=
      ncard_lt_ncard ⟨fun c hc ↦ ⟨hc.1.trans h, fun s hsS ↦ (hc.2 s hsS).trans (hs s hsS)⟩,
        fun hsub ↦ (hsub ⟨h, hs⟩).1.false⟩ hb
    intro a ha b hb hab
    obtain ⟨h1, h2⟩ := Prod.mk.inj hab
    have h1' (s) (hs : s ∈ S) : s (index a, 1) = s (index b, 1) := congrFun h1 ⟨s, hs⟩
    rcases lt_trichotomy a b with h | h | h
    · exact absurd h2 (key hb h h1').ne
    · exact h
    · exact absurd h2 (key ha h fun s hs ↦ (h1' s hs).symm).ne'
  have hc : {S : Finset Coord | ↑S ⊆ J}.Countable := by
    have := hJ.to_subtype
    refine (countable_range fun S : Finset J ↦ S.map (Embedding.subtype _)).mono fun S hSJ ↦ ?_
    exact ⟨S.subtype (· ∈ J), Finset.subtype_map_of_mem hSJ⟩
  refine not_countable_univ (α := OmegaOne) ((hc.biUnion fun S _ ↦ hS S).mono fun a _ ↦ ?_)
  obtain ⟨S, hSJ, hf⟩ := hno a
  exact mem_iUnion₂.2 ⟨S, hSJ, hf⟩

/-- A decreasing sequence of closed sets with empty intersection has no open expansion whose
closures have empty intersection. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  classical
  intro hcp
  have he (a : OmegaOne) : ∃ e : OmegaOne → ℕ, InjOn e (Iio a) :=
    countable_iff_exists_injOn.1 (OmegaOne.countable_Iio a)
  choose e he using he
  let F (m : ℕ) : Set Space := {f | ∃ a b, ∃ h : b < a, m ≤ e a b ∧
    f = pair (index a) (index b) (index.injective.ne h.ne')}
  have hFc (m) : IsClosed (F m) := isClosed_pairs _ fun f ⟨a, b, h, _, hf⟩ ↦ ⟨_, _, _, hf⟩
  have hFa : Antitone F := fun m n hmn f ⟨a, b, h, hm, hf⟩ ↦ ⟨a, b, h, hmn.trans hm, hf⟩
  have hF : ⋂ m, F m = ∅ := by
    refine eq_empty_of_forall_notMem fun f hf ↦ ?_
    obtain ⟨a, b, h, -, rfl⟩ := mem_iInter.1 hf 0
    obtain ⟨a', b', h', hm, hp⟩ := mem_iInter.1 hf (e a b + 1)
    obtain ⟨ha, hb⟩ := pair_inj hp
    obtain rfl := index.injective ha
    obtain rfl := index.injective hb
    omega
  obtain ⟨G, hG, hFG, -, hG0⟩ := hcp.exists_open_iInter_closure_eq_empty hFc hFa hF
  choose J hJ hJG using fun m ↦ exists_countable_control (hG m)
  obtain ⟨a, ha⟩ := exists_infinite_agree (countable_iUnion hJ)
  refine eq_empty_iff_forall_notMem.1 hG0 (eval (index a)) (mem_iInter.2 fun m ↦
    hJG m _ fun S hS ↦ ?_)
  obtain ⟨b, ⟨hb, hbS⟩, hm⟩ : ∃ b, (b < a ∧ ∀ s ∈ S, s (index b, 1) = s (index a, 1)) ∧
      m ≤ e a b := by
    by_contra! hlt
    refine ha S (hS.trans (subset_iUnion J m)) (Set.Finite.of_finite_image
      ((finite_lt_nat m).subset ?_) ((he a).mono fun b hb ↦ hb.1))
    rintro _ ⟨b, hb, rfl⟩
    exact hlt b hb
  refine ⟨_, hFG m ⟨a, b, hb, hm, rfl⟩, fun s hs ↦ ?_⟩
  simp [pair, eval, hbS s hs]

end TopologyByExample.SmallDenseCube
