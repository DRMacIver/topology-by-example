/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrefixTree
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.IsolatedLayers
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A new limit of sequences in the space of binary words

Let sequences of infinite binary words be given, at most one converging to each infinite word. Add
one point to the compact space of finite and infinite words, and let its neighbourhoods be the sets
with open trace which miss only countably many infinite words and contain almost all terms of each
of the given sequences. The space is compact, sober, semiregular, ω-Rothberger and strongly Choquet,
all of its retracts are closed, and it is not locally compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A choice of nontrivial convergent sequences of infinite binary words with different limits. -/
structure WordSequences where
  /-- The limits of the sequences. -/
  limits : Set (ℕ → Bool)
  /-- The sequence with a given limit. -/
  seq : (ℕ → Bool) → ℕ → ℕ → Bool
  injective : ∀ x ∈ limits, Function.Injective (seq x)
  tendsto : ∀ x ∈ limits, Tendsto (seq x) atTop (𝓝 x)
  ne : ∀ x ∈ limits, ∀ n, seq x n ≠ x

/-- The binary words with one more point `none`. -/
def PrefixTreeEnd (_ : WordSequences) := Option PrefixTree

namespace PrefixTreeEnd

open PrefixTree

variable {S : WordSequences}

/-- A word as a point of the space. -/
def word (p : PrefixTree) : PrefixTreeEnd S := some p

/-- The added point. -/
def new : PrefixTreeEnd S := none

/-- The trace of a set on the words. -/
def trace (U : Set (PrefixTreeEnd S)) : Set PrefixTree := word ⁻¹' U

theorem word_injective : Function.Injective (word (S := S)) := Option.some_injective _

theorem word_ne_new (p : PrefixTree) : word (S := S) p ≠ new := Option.some_ne_none p

@[elab_as_elim]
theorem rec' {motive : PrefixTreeEnd S → Prop} (h : ∀ p, motive (word p)) (h' : motive new)
    (x : PrefixTreeEnd S) : motive x := by
  cases x with
  | none => exact h'
  | some p => exact h p

/-- The sets of words whose complements are small: only countably many infinite words are missing,
and each of the given sequences is eventually in the set. -/
structure Large (S : WordSequences) (V : Set PrefixTree) : Prop where
  countable : {e | branch e ∉ V}.Countable
  eventually : ∀ x ∈ S.limits, ∀ᶠ n in atTop, branch (S.seq x n) ∈ V

theorem Large.mono {V W : Set PrefixTree} (h : Large S V) (hs : V ⊆ W) : Large S W :=
  ⟨h.countable.mono (by intro e he hV; exact he (hs hV)),
    fun x hx ↦ (h.eventually x hx).mono fun _ h ↦ hs h⟩

theorem Large.inter {V W : Set PrefixTree} (h : Large S V) (h' : Large S W) : Large S (V ∩ W) := by
  refine ⟨(h.countable.union h'.countable).mono fun e he ↦ ?_,
    fun x hx ↦ (h.eventually x hx).and (h'.eventually x hx)⟩
  by_cases hV : branch e ∈ V
  · exact .inr fun hW ↦ he ⟨hV, hW⟩
  · exact .inl hV

instance : TopologicalSpace (PrefixTreeEnd S) where
  IsOpen U := IsOpen (trace U) ∧ (new ∈ U → Large S (trace U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦
    ⟨by simp [trace], fun _ _ ↦ .of_forall fun _ ↦ mem_univ _⟩⟩
  isOpen_inter _ _ h h' := ⟨h.1.inter h'.1, fun hn ↦ (h.2 hn.1).inter (h'.2 hn.2)⟩
  isOpen_sUnion s h := by
    refine ⟨?_, ?_⟩
    · rw [trace, preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (h U hU).1
    · rintro ⟨U, hU, hn⟩
      exact ((h U hU).2 hn).mono (preimage_mono (subset_sUnion_of_mem hU))

theorem isOpen_iff {U : Set (PrefixTreeEnd S)} :
    IsOpen U ↔ IsOpen (trace U) ∧ (new ∈ U → Large S (trace U)) := Iff.rfl

theorem isClosed_iff {F : Set (PrefixTreeEnd S)} :
    IsClosed F ↔ IsClosed (trace F) ∧ (new ∉ F → Large S (trace F)ᶜ) := by
  rw [← isOpen_compl_iff, isOpen_iff, ← isOpen_compl_iff (s := trace F)]
  rfl

theorem trace_image (V : Set PrefixTree) : trace (S := S) (word '' V) = V :=
  preimage_image_eq _ word_injective

theorem new_notMem_image (V : Set PrefixTree) : new (S := S) ∉ word '' V := by
  rintro ⟨p, -, h⟩
  exact word_ne_new p h

theorem isOpen_image {V : Set PrefixTree} (hV : IsOpen V) : IsOpen (word (S := S) '' V) :=
  isOpen_iff.mpr ⟨by rwa [trace_image], fun h ↦ (new_notMem_image V h).elim⟩

theorem continuous_word : Continuous (word (S := S)) := continuous_def.mpr fun _ h ↦ h.1

theorem isOpenEmbedding_word : IsOpenEmbedding (word (S := S)) :=
  .of_continuous_injective_isOpenMap continuous_word word_injective fun _ h ↦ isOpen_image h

/-- Adding the new point to a large open set of words gives an open set. -/
theorem isOpen_insert {V : Set PrefixTree} (hV : IsOpen V) (h : Large S V) :
    IsOpen (insert new (word (S := S) '' V)) := by
  have ht : trace (S := S) (insert new (word '' V)) = V := by
    ext p
    simp only [trace, mem_preimage, mem_insert_iff, word_ne_new, false_or,
      word_injective.mem_set_image]
  exact isOpen_iff.mpr ⟨by rwa [ht], fun _ ↦ by rwa [ht]⟩

theorem large_compl_of_subsingleton {V : Set PrefixTree}
    (h : {e | branch e ∈ V}.Subsingleton) : Large S Vᶜ := by
  refine ⟨by simpa only [mem_compl_iff, not_not] using h.countable, fun x hx ↦ ?_⟩
  by_cases he : ∃ n, branch (S.seq x n) ∈ V
  · obtain ⟨n, hn⟩ := he
    filter_upwards [eventually_gt_atTop n] with m hm h'
    exact hm.ne' (S.injective x hx (h h' hn))
  · exact .of_forall fun n hn ↦ he ⟨n, hn⟩

/-- A closed set without the new point contains no nonempty open set of infinite words. -/
theorem not_subset_of_isClosed {F : Set (PrefixTreeEnd S)} (hF : IsClosed F) (hn : new ∉ F)
    {V : Set PrefixTree} (hV : IsOpen V) {e : ℕ → Bool} (he : branch e ∈ V)
    (hs : word '' V ⊆ F) : False :=
  not_countable_of_isOpen (hV.preimage continuous_branch) ⟨e, he⟩ <|
    ((isClosed_iff.mp hF).2 hn).countable.mono fun f (hf : branch f ∈ V) ↦
      not_not_intro (hs (mem_image_of_mem _ hf))

instance : T1Space (PrefixTreeEnd S) where
  t1 x := by
    induction x using rec' with
    | h p =>
      have ht : trace (S := S) {word p} = {p} := by
        ext q
        exact word_injective.eq_iff
      refine isClosed_iff.mpr ⟨by rw [ht]; exact isClosed_singleton, fun _ ↦ ?_⟩
      rw [ht]
      exact large_compl_of_subsingleton fun e he f hf ↦ branch_injective (Eq.trans he hf.symm)
    | h' =>
      refine isClosed_iff.mpr ⟨?_, fun h ↦ (h rfl).elim⟩
      convert isClosed_empty
      exact eq_empty_of_forall_notMem fun p hp ↦ word_ne_new p hp

instance : CompactSpace (PrefixTreeEnd S) where
  isCompact_univ := by
    refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ new))
    obtain ⟨t, ht⟩ := ((hU i).1.isClosed_compl.isCompact.image
      (continuous_word (S := S))).elim_finite_subcover U hU ((subset_univ _).trans hc)
    classical
    refine ⟨insert i t, fun x _ ↦ ?_⟩
    simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union]
    induction x using rec' with
    | h p =>
      by_cases hp : word p ∈ U i
      · exact .inl hp
      · exact .inr (ht ⟨p, hp, rfl⟩)
    | h' => exact .inl hi

/-- The complement of a neighbourhood of the new point is countable. -/
theorem omegaRothberger : CoverGames.Wins .omega .one .sequence (PrefixTreeEnd S) := by
  refine omegaRothberger_of_countable_compl (finite_singleton new) fun U hU h ↦ ?_
  refine (((hU.2 (h rfl)).countable.image fun e ↦ word (branch e)).union
    (countable_words.image word)).mono fun x hx ↦ ?_
  induction x using rec' with
  | h p =>
    by_cases hp : p ∈ range branch
    · obtain ⟨e, rfl⟩ := hp
      exact .inl ⟨e, hx, rfl⟩
    · exact .inr ⟨p, hp, rfl⟩
  | h' => exact (hx (h rfl)).elim

instance : SoberSpace (PrefixTreeEnd S) where
  sober {F} hF hc := by
    have key {p : PrefixTree} (hp : word p ∈ F) {x : PrefixTreeEnd S} (hx : x ∈ F) :
        x = word p := by
      have h₁ {q : PrefixTree} (hq : word q ∈ F) : q = p := by
        by_contra hne
        obtain ⟨U, V, hU, hV, hqU, hpV, hd⟩ := t2_separation hne
        obtain ⟨y, -, ⟨a, ha, rfl⟩, b, hb, he⟩ := hF.isPreirreducible _ _
          (isOpen_image (S := S) hU) (isOpen_image (S := S) hV) ⟨_, hq, q, hqU, rfl⟩
          ⟨_, hp, p, hpV, rfl⟩
        exact disjoint_left.mp hd ha (word_injective he ▸ hb)
      by_contra hne
      obtain ⟨y, hy, ⟨a, -, rfl⟩, h⟩ := hF.isPreirreducible _ {word p}ᶜ
        (isOpen_image (S := S) isOpen_univ) isOpen_compl_singleton
        ⟨_, hp, p, mem_univ _, rfl⟩ ⟨x, hx, hne⟩
      exact h (congrArg word (h₁ hy))
    obtain ⟨x, hx⟩ := hF.nonempty
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, isClosed_singleton.closure_eq]
    refine (singleton_subset_iff.mpr hx).antisymm fun y hy ↦ ?_
    induction x using rec' with
    | h p => exact key hx hy
    | h' =>
      induction y using rec' with
      | h p => exact (key hy hx).symm
      | h' => rfl

theorem wellFilteredSpace : WellFilteredSpace (PrefixTreeEnd S) := wellFilteredSpace_of_soberSpace

theorem stronglyChoquetSpace : StronglyChoquetSpace (PrefixTreeEnd S) := by
  refine StronglyChoquetSpace.tactic (fun _ x U V ↦ ∀ p, x = word p →
    ∃ K, IsClosed K ∧ V ⊆ word '' K ∧ word '' K ⊆ U) ?_ ?_
  · intro _ x U hU
    induction x using rec' with
    | h p =>
      have hp : trace U ∈ 𝓝 p := continuous_word.continuousAt hU
      obtain ⟨K, hK, hc, hs⟩ := exists_mem_nhds_isClosed_subset hp
      exact ⟨word '' K, isOpenEmbedding_word.image_mem_nhds.mpr hK, image_subset_iff.mpr hs,
        fun _ _ ↦ ⟨K, hc, Subset.rfl, image_subset_iff.mpr hs⟩⟩
    | h' => exact ⟨U, hU, Subset.rfl, fun p hp ↦ (word_ne_new p hp.symm).elim⟩
  · intro x U hU ha h
    by_cases hx : ∃ n p, x n = word p
    · obtain ⟨n, p, hn⟩ := hx
      have hw : ∀ m, ∃ K, IsClosed K ∧ U (n + m + 1) ⊆ word '' K ∧ word '' K ⊆ U (n + m) := by
        intro m
        have hm : ∃ q, x (n + m) = word q := by
          rcases m with _ | m
          · exact ⟨p, hn⟩
          · obtain ⟨V, _, _, hV, hUV⟩ := h n
            obtain ⟨K, _, hVK, _⟩ := hV p hn
            obtain ⟨q, _, hq⟩ := hVK (hUV (ha (by omega : n + 1 ≤ n + (m + 1))
              (mem_of_mem_nhds (hU (n + (m + 1))))))
            exact ⟨q, hq.symm⟩
        obtain ⟨q, hq⟩ := hm
        obtain ⟨V, _, _, hV, hUV⟩ := h (n + m)
        obtain ⟨K, hK, hVK, hKU⟩ := hV q hq
        exact ⟨K, hK, hUV.trans hVK, hKU⟩
      choose K hK hUK hKU using hw
      obtain ⟨q, hq⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
        (fun m ↦ (image_subset_image_iff (word_injective (S := S))).mp
          ((hKU (m + 1)).trans (hUK m)))
        (fun m ↦ (Nonempty.mono (hUK m) ⟨_, mem_of_mem_nhds (hU _)⟩).of_image)
        (hK 0).isCompact hK
      refine ⟨word q, fun m ↦ ?_⟩
      exact ha (Nat.le_add_left m n) (hKU m (mem_image_of_mem _ (mem_iInter.mp hq m)))
    · push Not at hx
      refine ⟨new, fun n ↦ ?_⟩
      have h := mem_of_mem_nhds (hU n)
      have hy := hx n
      generalize x n = y at h hy
      induction y using rec' with
      | h p => exact (hy p rfl).elim
      | h' => exact h

theorem closure_image_subset {V K : Set PrefixTree} (hK : IsClosed K) (h : V ⊆ K) :
    closure (word (S := S) '' V) ⊆ insert new (word '' K) := by
  refine closure_minimal ((image_mono h).trans (subset_insert _ _)) (isClosed_iff.mpr ⟨?_, ?_⟩)
  · convert hK using 1
    ext p
    simp only [trace, mem_preimage, mem_insert_iff, word_ne_new, false_or,
      word_injective.mem_set_image]
  · exact fun hn ↦ (hn (mem_insert _ _)).elim

theorem semiregularSpace : SemiregularSpace (PrefixTreeEnd S) := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior)
    fun x U hx hU ↦ ?_⟩
  suffices ∃ V, IsOpen V ∧ x ∈ V ∧ interior (closure V) ⊆ U by
    obtain ⟨V, hV, hxV, hVU⟩ := this
    exact ⟨interior (closure V), interior_closure_idem,
      interior_maximal subset_closure hV hxV, hVU⟩
  induction x using rec' with
  | h p =>
    obtain ⟨e, he⟩ : ∃ e, p ≠ branch e := by
      by_contra! h
      exact absurd (branch_injective ((h fun _ ↦ true).symm.trans (h fun _ ↦ false)))
        fun h ↦ Bool.noConfusion (congrFun h 0)
    have hn : trace U ∩ {branch e}ᶜ ∈ 𝓝 p :=
      (hU.1.inter isOpen_compl_singleton).mem_nhds ⟨hx, he⟩
    obtain ⟨K, hK, hc, hs⟩ := exists_mem_nhds_isClosed_subset hn
    refine ⟨word '' interior K, isOpen_image isOpen_interior,
      mem_image_of_mem _ (mem_interior_iff_mem_nhds.mpr hK), fun y hy ↦ ?_⟩
    have hsub := closure_image_subset (S := S) hc interior_subset
    obtain rfl | ⟨q, hq, rfl⟩ := hsub (interior_subset hy)
    · refine (not_subset_of_isClosed (isOpen_interior.isClosed_compl) (fun h ↦ h hy)
        hc.isOpen_compl (e := e) (fun h ↦ (hs h).2 rfl) ?_).elim
      rintro _ ⟨q, hq, rfl⟩ h
      obtain h | ⟨r, hr, h⟩ := hsub (interior_subset h)
      · exact word_ne_new q h
      · exact hq (word_injective h ▸ hr)
    · exact (hs hq).1
  | h' =>
    let T : Set (ℕ → Bool) := {e | branch e ∉ trace U}
    have hT : IsClosed T := hU.1.isClosed_compl.preimage continuous_branch
    let V : Set PrefixTree := trace U ∩ (prefixes T)ᶜ
    have hb (e) : branch e ∈ V ↔ branch e ∈ trace U := by
      simp only [V, mem_inter_iff, mem_compl_iff, branch_mem_prefixes, T, mem_ofPred_eq, not_not,
        and_self]
    have hV : IsOpen V := hU.1.inter (isClosed_prefixes hT).isOpen_compl
    have hl : Large S V := ⟨by simpa only [hb] using (hU.2 hx).countable,
      by simpa only [hb] using (hU.2 hx).eventually⟩
    refine ⟨_, isOpen_insert hV hl, mem_insert _ _, fun y hy ↦ ?_⟩
    have hw {f : ℕ → Bool} {n : ℕ} (h : word (pt f n) ∈ interior (closure
        (insert new (word (S := S) '' V)))) : pt f n ∈ V := by
      obtain ⟨_, ⟨q, rfl, rfl⟩, h⟩ := mem_closure_iff.mp (interior_subset h) _
        (isOpen_image (isOpen_word f n)) (mem_image_of_mem _ rfl)
      obtain h | ⟨r, hr, h⟩ := h
      · exact (word_ne_new _ h).elim
      · exact word_injective h ▸ hr
    induction y using rec' with
    | h p =>
      obtain ⟨f, rfl⟩ | ⟨f, n, rfl⟩ := cases p
      · by_contra hf
        obtain ⟨n, hn⟩ := ((tendsto_pt f).eventually
          ((isOpen_interior.preimage (continuous_word (S := S))).mem_nhds hy)).exists
        exact (hw hn).2 (pt_mem_prefixes hf n)
      · exact (hw hy).1
    | h' => exact hx

/-- A sequence of words which converges to an infinite word and avoids the given sequence with that
limit has a complement which is a neighbourhood of the new point. -/
theorem large_compl_insert {x : ℕ → Bool} {z : ℕ → PrefixTree} (hz : Tendsto z atTop (𝓝 (branch x)))
    (h : ∀ k, ¬(x ∈ S.limits ∧ z k ∈ branch '' range (S.seq x))) :
    Large S (insert (branch x) (range z))ᶜ := by
  refine ⟨?_, fun y hy ↦ ?_⟩
  · refine ((((countable_range z).insert (branch x)).preimage_of_injOn
      branch_injective.injOn).mono fun e he ↦ ?_)
    exact not_not.mp he
  by_cases hxy : y = x
  · subst hxy
    refine .of_forall fun n ↦ ?_
    rintro (h' | ⟨k, hk⟩)
    · exact S.ne y hy n (branch_injective h')
    · exact h k ⟨hy, hk ▸ mem_image_of_mem _ (mem_range_self n)⟩
  · obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation fun h ↦ hxy (branch_injective h).symm
    have hk : {k | z k ∉ U}.Finite := by
      rw [← Nat.cofinite_eq_atTop] at hz
      exact hz (hU.mem_nhds hxU)
    have hf : (branch ⁻¹' (z '' {k | z k ∉ U})).Finite :=
      (hk.image z).preimage branch_injective.injOn
    have h₁ : ∀ᶠ n in atTop, S.seq y n ∉ branch ⁻¹' (z '' {k | z k ∉ U}) := by
      rw [← Nat.cofinite_eq_atTop]
      exact (S.injective y hy).tendsto_cofinite hf.compl_mem_cofinite
    filter_upwards [h₁, (continuous_branch.tendsto y).comp (S.tendsto y hy) (hV.mem_nhds hyV)]
      with n hn hnV
    rintro (h' | ⟨k, hk⟩)
    · exact disjoint_left.mp hd hxU (h' ▸ hnV)
    · refine hn ⟨k, fun hk' ↦ disjoint_left.mp hd hk' (hk ▸ hnV), hk⟩

theorem isClosed_insert_range {x : ℕ → Bool} {z : ℕ → PrefixTree}
    (hz : Tendsto z atTop (𝓝 (branch x))) : IsClosed (insert (branch x) (range z)) :=
  hz.isCompact_insert_range.isClosed

/-- The terms of a sequence as in `large_compl_insert` do not converge to the new point. -/
theorem exists_nhds_new {x : ℕ → Bool} {z : ℕ → PrefixTree} (hz : Tendsto z atTop (𝓝 (branch x)))
    (h : ∀ k, ¬(x ∈ S.limits ∧ z k ∈ branch '' range (S.seq x))) :
    ∃ U : Set (PrefixTreeEnd S), IsOpen U ∧ new ∈ U ∧ ∀ k, word (z k) ∉ U := by
  refine ⟨_, isOpen_insert (isClosed_insert_range hz).isOpen_compl (large_compl_insert hz h),
    mem_insert _ _, fun k ↦ ?_⟩
  rintro (h' | ⟨q, hq, h'⟩)
  · exact word_ne_new _ h'
  · exact hq (word_injective h' ▸ .inr (mem_range_self k))

theorem closedRetracts : ClosedRetracts (PrefixTreeEnd S) where
  out L r hr hL he := by
    have hfix {x} (hx : x ∈ L) : r x = x := he hx
    have hc : IsClosed (trace L) := by
      refine isClosed_of_closure_subset fun p hp ↦ ?_
      by_contra hpL
      obtain ⟨q, hq⟩ | hq : (∃ q, r (word p) = word q) ∨ r (word p) = new := by
        induction r (word p) using rec' with
        | h q => exact .inl ⟨q, rfl⟩
        | h' => exact .inr rfl
      · have hne : p ≠ q := by
          rintro rfl
          exact hpL (show word p ∈ L from hq ▸ hL _)
        obtain ⟨U, V, hU, hV, hpU, hqV, hd⟩ := t2_separation hne
        obtain ⟨z, ⟨hzU, hzV⟩, hzL⟩ := mem_closure_iff.mp hp (U ∩ word ⁻¹' (r ⁻¹' (word '' V)))
          (hU.inter (((isOpen_image hV).preimage hr).preimage continuous_word))
          ⟨hpU, by rw [mem_preimage, mem_preimage, hq]; exact mem_image_of_mem _ hqV⟩
        rw [mem_preimage, mem_preimage, hfix hzL, word_injective.mem_set_image] at hzV
        exact disjoint_left.mp hd hzU hzV
      · have hnew : new ∈ L := hq ▸ hL _
        obtain ⟨x, rfl⟩ | ⟨x, n, rfl⟩ := cases p
        swap
        · obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp hp _ (isOpen_word x n) rfl
          exact hpL h
        let L' : Set PrefixTree := {z ∈ trace L | ¬(x ∈ S.limits ∧ z ∈ branch '' range (S.seq x))}
        have hL' : branch x ∉ closure L' := by
          intro h
          obtain ⟨z, hz, hzx⟩ := mem_closure_iff_seq_limit.mp h
          obtain ⟨U, hU, hnU, hzU⟩ := exists_nhds_new (S := S) hzx fun k ↦ (hz k).2
          obtain ⟨k, hk'⟩ := (hzx.eventually (((hU.preimage hr).preimage
            continuous_word).mem_nhds (show r (word (branch x)) ∈ U from hq ▸ hnU))).exists
          change r (word (z k)) ∈ U at hk'
          rw [hfix (hz k).1] at hk'
          exact hzU k hk'
        obtain ⟨z, hzc, hzL⟩ := mem_closure_iff.mp hp _ isClosed_closure.isOpen_compl hL'
        have hz : x ∈ S.limits ∧ z ∈ branch '' range (S.seq x) := by
          by_contra h
          exact hzc (subset_closure ⟨hzL, h⟩)
        obtain ⟨hx, _, ⟨n, rfl⟩, rfl⟩ := hz
        let R : Set PrefixTree :=
          insert (branch x) (range fun m ↦ if m = n then branch x else branch (S.seq x m))
        have hR : IsClosed R := by
          refine isClosed_insert_range (((continuous_branch.tendsto x).comp
            (S.tendsto x hx)).congr' ?_)
          filter_upwards [eventually_gt_atTop n] with m hm
          simp only [Function.comp_apply, hm.ne', ite_false]
        let G : Set PrefixTree := (closure L')ᶜ ∩ Rᶜ
        have hG : IsOpen G := isClosed_closure.isOpen_compl.inter hR.isOpen_compl
        have hnG : branch (S.seq x n) ∈ G := by
          refine ⟨hzc, ?_⟩
          rintro (h | ⟨m, h⟩)
          · exact S.ne x hx n (branch_injective h)
          · dsimp only at h
            split_ifs at h with hm
            · exact S.ne x hx n (branch_injective h).symm
            · exact hm (S.injective x hx (branch_injective h))
        have hGL : ∀ z ∈ G, word z ∈ L → z = branch (S.seq x n) := by
          intro z hz hzL
          have h : x ∈ S.limits ∧ z ∈ branch '' range (S.seq x) := by
            by_contra h
            exact hz.1 (subset_closure ⟨hzL, h⟩)
          obtain ⟨-, _, ⟨m, rfl⟩, rfl⟩ := h
          by_contra hne
          refine hz.2 (.inr ⟨m, ?_⟩)
          have hm : m ≠ n := by
            rintro rfl
            exact hne rfl
          simp only [hm, ite_false]
        refine not_subset_of_isClosed
          (isClosed_singleton (x := word (S := S) (branch (S.seq x n)))|>.preimage hr)
          (fun h ↦ word_ne_new _ (Eq.symm ((hfix hnew).symm.trans h)))
          (V := word ⁻¹' (r ⁻¹' (word '' G)))
          (((isOpen_image hG).preimage hr).preimage continuous_word) (e := S.seq x n) ?_ ?_
        · rw [mem_preimage, mem_preimage, hfix hzL]
          exact mem_image_of_mem _ hnG
        · rintro _ ⟨y, ⟨w, hw, hwy⟩, rfl⟩
          have := hGL w hw (hwy ▸ hL _)
          exact hwy.symm.trans (congrArg word this)
    refine isClosed_iff.mpr ⟨hc, fun hn ↦ large_compl_of_subsingleton ?_⟩
    have key {e} (heL : word (branch e) ∈ L) : r new = word (branch e) := by
      by_contra hne
      obtain ⟨q, hq⟩ : ∃ q, r new = word q := by
        have h := hL new
        generalize r new = y at h
        induction y using rec' with
        | h q => exact ⟨q, rfl⟩
        | h' => exact (hn h).elim
      have hne' : branch e ≠ q := fun h ↦ hne (hq.trans (congrArg word h.symm))
      obtain ⟨U, V, hU, hV, heU, hqV, hd⟩ := t2_separation hne'
      refine not_subset_of_isClosed ((isOpen_image (S := S) hV).isClosed_compl.preimage hr)
        (fun h ↦ h (by rw [hq]; exact mem_image_of_mem _ hqV))
        (V := word ⁻¹' (r ⁻¹' (word '' U)))
        (((isOpen_image hU).preimage hr).preimage continuous_word) (e := e) ?_ ?_
      · rw [mem_preimage, mem_preimage, hfix heL]
        exact mem_image_of_mem _ heU
      · rintro _ ⟨y, ⟨w, hw, hwy⟩, rfl⟩ ⟨v, hv, hvy⟩
        exact disjoint_left.mp hd hw (word_injective (hvy.trans hwy.symm) ▸ hv)
    exact fun e he f hf ↦ branch_injective (word_injective ((key he).symm.trans (key hf)))

theorem not_locallyCompactSpace : ¬LocallyCompactSpace (PrefixTreeEnd S) := by
  intro _
  let x : ℕ → Bool := fun _ ↦ true
  obtain ⟨K, hK, hKx, hKc⟩ := LocallyCompactSpace.local_compact_nhds (new (S := S))
    {word (branch x)}ᶜ (isOpen_compl_singleton.mem_nhds (word_ne_new _).symm)
  obtain ⟨U, hUK, hU, hn⟩ := mem_nhds_iff.mp hK
  have hx : branch x ∈ closure (trace U ∩ (range branch)ᶜ) := by
    refine mem_closure_iff.mpr fun V hV hxV ↦ ?_
    obtain ⟨e, he, heU⟩ : ∃ e, branch e ∈ V ∧ branch e ∈ trace U := by
      by_contra! h
      exact not_countable_of_isOpen (hV.preimage continuous_branch) ⟨x, hxV⟩
        ((hU.2 hn).countable.mono fun e he ↦ h e he)
    obtain ⟨n, hn⟩ := ((tendsto_pt e).eventually ((hV.inter hU.1).mem_nhds ⟨he, heU⟩)).exists
    exact ⟨_, hn.1, hn.2, fun ⟨f, hf⟩ ↦ pt_ne_branch e f n hf.symm⟩
  obtain ⟨z, hz, hzx⟩ := mem_closure_iff_seq_limit.mp hx
  have hl := large_compl_insert (S := S) hzx fun k h ↦
    (hz k).2 (image_subset_range _ _ h.2)
  have hc : IsClosed (word (S := S) '' insert (branch x) (range z)) := by
    refine isClosed_iff.mpr ⟨?_, fun _ ↦ ?_⟩
    · rw [trace_image]
      exact isClosed_insert_range hzx
    · rwa [trace_image]
  have hc' := isOpenEmbedding_word.isInducing.isCompact_preimage_iff
    (K := K ∩ word (S := S) '' insert (branch x) (range z))
    (inter_subset_right.trans (image_subset_range _ _)) |>.mpr (hKc.inter_right hc)
  have := hc'.isClosed.mem_of_tendsto hzx (.of_forall fun k ↦
    ⟨hUK (hz k).1, mem_image_of_mem _ (.inr (mem_range_self k))⟩)
  exact hKx this.1 rfl

/-- Every set in the space is saturated. -/
theorem isSaturated (K : Set (PrefixTreeEnd S)) : IsSaturated K :=
  isSaturated_iff_forall_specLE.2 fun _ hx _ hxy ↦ (specLE_iff_specializes.1 hxy).eq ▸ hx

section Limits

variable {x : ℕ → Bool}

theorem tendsto_new (hx : x ∈ S.limits) :
    Tendsto (fun n ↦ word (S := S) (branch (S.seq x n))) atTop (𝓝 new) :=
  tendsto_nhds.mpr fun _ hU hn ↦ (hU.2 hn).eventually x hx

/-- A sequence with its limit at the new point is compact, but its trace is not. -/
theorem not_isCompact_inter (hx : x ∈ S.limits) {K : Set (PrefixTreeEnd S)}
    (h : trace K = range fun n ↦ branch (S.seq x n)) (hK : IsCompact (K ∩ range word)) : False := by
  have hc := (isOpenEmbedding_word.isInducing.isCompact_preimage_iff inter_subset_right).mpr hK
  obtain ⟨n, hn⟩ : branch x ∈ range fun n ↦ branch (S.seq x n) := by
    rw [← h]
    refine (hc.isClosed.mem_of_tendsto ((continuous_branch.tendsto x).comp (S.tendsto x hx))
      (.of_forall fun n ↦ ⟨?_, mem_range_self _⟩)).1
    have : branch (S.seq x n) ∈ trace K := h ▸ mem_range_self n
    exact this
  exact S.ne x hx n (branch_injective hn)

theorem trace_insert_range (x : ℕ → Bool) :
    trace (insert new (range fun n ↦ word (S := S) (branch (S.seq x n)))) =
      range fun n ↦ branch (S.seq x n) := by
  ext p
  simp only [trace, mem_preimage, mem_insert_iff, word_ne_new, false_or, mem_range,
    word_injective.eq_iff]

theorem not_coherentSpace (h : S.limits.Nonempty) : ¬CoherentSpace (PrefixTreeEnd S) := by
  intro _
  obtain ⟨x, hx⟩ := h
  exact not_isCompact_inter hx (trace_insert_range x) (CoherentSpace.isCompact_inter _ _
    (tendsto_new hx).isCompact_insert_range (isSaturated _)
    (isCompact_range continuous_word) (isSaturated _))

theorem not_kcSpace (h : S.limits.Nonempty) : ¬KCSpace (PrefixTreeEnd S) := by
  intro _
  obtain ⟨x, hx⟩ := h
  refine not_isCompact_inter hx (trace_insert_range x) ?_
  exact (isCompact_range continuous_word).inter_left (KCSpace.isClosed_of_isCompact _
    (tendsto_new hx).isCompact_insert_range)

/-- If every uncountable closed set of infinite words contains infinitely many terms of one of the
given sequences, the space is sequential. -/
theorem sequentialSpace (h : ∀ A : Set (ℕ → Bool), IsClosed A → ¬A.Countable →
    ∃ x ∈ S.limits, ∃ᶠ n in atTop, S.seq x n ∈ A) : SequentialSpace (PrefixTreeEnd S) where
  isClosed_of_seq F hF := by
    have hc : IsClosed (trace F) := IsSeqClosed.isClosed fun z p hz hp ↦
      hF hz ((continuous_word.tendsto p).comp hp)
    refine isClosed_iff.mpr ⟨hc, fun hn ↦ ?_⟩
    have key : ∀ x ∈ S.limits, ¬∃ᶠ n in atTop, branch (S.seq x n) ∈ trace F := by
      intro x hx hf
      obtain ⟨φ, hφ, hφF⟩ := extraction_of_frequently_atTop hf
      exact hn (hF hφF ((tendsto_new hx).comp hφ.tendsto_atTop))
    refine ⟨?_, fun x hx ↦ not_frequently.mp (key x hx)⟩
    by_contra hu
    have hu' : ¬(branch ⁻¹' trace F).Countable := by
      simpa only [mem_compl_iff, not_not] using! hu
    obtain ⟨x, hx, hf⟩ := h _ (hc.preimage continuous_branch) hu'
    exact key x hx hf

end Limits

end PrefixTreeEnd

end TopologyByExample
