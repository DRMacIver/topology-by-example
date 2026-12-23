/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockWords
import all TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.DiscreteFamilyExpansions

/-!
# Connectedness and size of the space of words over a block

The nonempty words split into relatively clopen pieces according to their endings, whereas the words
together form a connected set. So the empty word is a dispersion point of the set of words. The
auxiliary isolated sequence converges to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

namespace TopologyByExample.BlockWords.Block

open Space

variable {B : Type} [TopologicalSpace B] (s : Block B)

private theorem attach_mem (w : List s.Letter) (b : B) : s.attach w b ∈ range (word (s := s)) := by
  unfold attach
  split_ifs <;> exact ⟨_, rfl⟩

/-- The words form a connected set. -/
theorem isPreconnected_words : IsPreconnected (range (word (s := s))) := by
  classical
  refine isPreconnected_iff_preconnectedSpace.mpr (preconnectedSpace_iff_clopen.mpr fun T hT ↦ ?_)
  let r (w : List s.Letter) : range (word (s := s)) := ⟨word w, w, rfl⟩
  let f : C(range (word (s := s)), ℝ) := ⟨T.indicator 1, hT.continuous_indicator continuous_one⟩
  have h (w) : f (r w) = f (r []) := by
    let g : C(B, range (word (s := s))) :=
      ⟨fun b ↦ ⟨s.attach w b, s.attach_mem w b⟩, (s.continuous_attach w).subtype_mk _⟩
    have ht : g (s.pole true) = r w := Subtype.ext (s.attach_left w)
    have hf : g (s.pole false) = r [] := Subtype.ext (s.attach_right w)
    rw [← ht, ← hf]
    exact s.agree (f.comp g)
  by_cases h0 : r [] ∈ T
  · refine .inr (eq_univ_of_forall ?_)
    rintro ⟨_, w, rfl⟩
    by_contra hw
    have := h w
    simp [f, r, h0, hw] at this
  · refine .inl (eq_empty_of_forall_notMem ?_)
    rintro ⟨_, w, rfl⟩ hw
    have := h w
    simp [f, r, h0, hw] at this

private theorem dot_ne_word (i) (w) : (dot i : s.Space) ≠ word w := by simp

/-- The empty word is in the closure of the auxiliary sequence. -/
theorem tendsto_dot : Tendsto (dot (s := s)) atTop (𝓝 (word [])) := by
  refine tendsto_nhds.mpr fun U hU hx ↦ ?_
  obtain ⟨n, V, hV, hx, hs⟩ := hU _ hx
  filter_upwards [eventually_ge_atTop n] with i hi using hs (hV.dots hx i hi)

private theorem isOpen_ending' {G : Set B} (hG : IsOpen G) (w : List s.Letter) :
    IsOpen (s.cone univ G w) := by
  classical
  apply Basic.isOpen (n := 0)
  refine ⟨fun v ↦ ?_, fun _ h _ _ ↦ Or.inr ⟨trivial, h⟩, fun h ↦ h.elim, fun h ↦ h.elim⟩
  rw [s.fiber_cone]
  refine IsOpen.union ?_ ?_
  · split
    · exact hG.preimage continuous_subtypeVal
    · exact isOpen_empty
  · split
    · exact isOpen_univ
    · exact isOpen_empty

/-- The words of the form `v ++ a :: w` with `a ∈ G` form an open set, whose complement is
open apart from the empty word. -/
private theorem isOpen_ending {G : Set B} (hG : IsClopen G) (he : ∀ e, s.pole e ∉ G)
    (w : List s.Letter) : IsOpen (s.cone univ G w) ∧ IsOpen ((s.cone univ G w)ᶜ \ {word []}) := by
  classical
  obtain ⟨n, hn⟩ := s.avoid hG.1 he
  refine ⟨s.isOpen_ending' hG.2 w, ?_⟩
  apply Basic.isOpen (n := n)
  refine ⟨fun v ↦ ?_, ?_, fun h ↦ (h.2 rfl).elim, fun h ↦ (h.2 rfl).elim⟩
  · have : s.fiber ((s.cone univ G w)ᶜ \ {word []}) v = (s.fiber (s.cone univ G w) v)ᶜ := by
      ext a
      simp [fiber]
    rw [this, isOpen_compl_iff, s.fiber_cone]
    refine IsClosed.union ?_ ?_
    · split
      · exact hG.1.preimage continuous_subtypeVal
      · exact isClosed_empty
    · split
      · exact isClosed_univ
      · exact isClosed_empty
  · refine fun v hv a ha ↦ ⟨?_, by simp⟩
    rintro (⟨_, h⟩ | ⟨_, h⟩)
    · exact disjoint_left.mp (hn true) ha h
    · exact hv.1 h

private theorem over_append (G : Set B) (w v : List s.Letter) {a : s.Letter} (ha : a.val ∈ G) :
    s.over univ G w (v ++ a :: w) := by
  induction v with
  | nil => exact Or.inl ⟨rfl, ha⟩
  | cons b v ih => exact Or.inr ⟨trivial, ih⟩

private theorem exists_of_over {G : Set B} {w v : List s.Letter} (h : s.over univ G w v) :
    ∃ u a, a.val ∈ G ∧ v = u ++ a :: w := by
  induction v with
  | nil => exact h.elim
  | cons b v ih =>
    rcases h with ⟨rfl, h⟩ | ⟨-, h⟩
    · exact ⟨[], b, h, rfl⟩
    · obtain ⟨u, a, ha, rfl⟩ := ih h
      exact ⟨b :: u, a, ha, rfl⟩

private theorem exists_split {v w : List s.Letter} (h : v ≠ w) (hl : v.length ≤ w.length) :
    ∃ u a t, w = u ++ a :: t ∧ ∀ u' a', v = u' ++ a' :: t → a' ≠ a := by
  induction w generalizing v with
  | nil => exact (h (List.length_eq_zero_iff.mp (by simpa using hl))).elim
  | cons b w ih =>
    by_cases hv : v = w
    · refine ⟨[], b, w, rfl, fun u' a' h' ↦ ?_⟩
      have := congrArg List.length (hv.symm.trans h')
      simp at this
      omega
    · rcases hl.eq_or_lt with hl | hl
      · match v with
        | c :: v =>
          by_cases hv' : v = w
          · subst hv'
            refine ⟨[], b, v, rfl, fun u' a' h' hab ↦ h ?_⟩
            have hu : u' = [] := by
              have h1 := congrArg List.length h'
              simp only [List.length_cons, List.length_append] at h1
              exact List.length_eq_zero_iff.mp (by omega)
            subst hu
            rw [(List.cons.inj h').1, hab]
          · obtain ⟨u, a, t, rfl, hu⟩ := ih hv' (by simpa using hl.le)
            refine ⟨b :: u, a, t, rfl, fun u' a' h' ↦ ?_⟩
            match u' with
            | [] =>
              have h1 := congrArg List.length h'
              simp at h1 hl
              omega
            | c' :: u' => exact hu u' a' (List.cons.inj h').2
      · obtain ⟨u, a, t, rfl, hu⟩ := ih hv (Nat.lt_succ_iff.mp hl)
        exact ⟨b :: u, a, t, rfl, hu⟩

variable [T1Space B]

/-- Removing the empty word leaves a totally disconnected set. -/
theorem isTotallyDisconnected_nonempty : IsTotallyDisconnected ({word []}ᶜ : Set s.Space) := by
  intro C hC hp
  have key (v w : List s.Letter) (hv : word v ∈ C) (hw : word w ∈ C) (hl : v.length ≤ w.length) :
      v = w := by
    by_contra hn
    obtain ⟨u, a, t, rfl, h⟩ := s.exists_split hn hl
    let F : Set s.Letter := {b | ∃ u', v = u' ++ b :: t}
    have hF : F.Subsingleton := by
      rintro b ⟨u, rfl⟩ c ⟨u', h'⟩
      have := (List.append_inj_right' h' (by simp))
      exact (List.cons.inj this).1
    obtain ⟨G, hG, ha, hsub, he⟩ := s.patch a.val a.property (Subtype.val '' F)ᶜ
      (hF.finite.image _).isClosed.isOpen_compl (by
        rintro ⟨b, ⟨u', hb⟩, he⟩
        exact h u' b hb (Subtype.ext he))
    obtain ⟨h1, h2⟩ := s.isOpen_ending hG he t
    have h3 := hp.subset_left_of_subset_union h1 h2
      (disjoint_compl_right.mono_right sdiff_subset) (fun z hz ↦ by
        by_cases hc : z ∈ s.cone univ G t
        · exact Or.inl hc
        · exact Or.inr ⟨hc, hC hz⟩) ⟨_, hw, s.over_append G t u ha⟩ hv
    obtain ⟨u', b, hb, hv'⟩ := s.exists_of_over (show s.over univ G t v from h3)
    exact hsub hb ⟨b, ⟨u', hv'⟩, rfl⟩
  have hdot (i) (hi : dot i ∈ C) : C ⊆ {dot i} :=
    hp.subset_isClopen ⟨isClosed_singleton, s.dot_open i⟩ ⟨_, hi, rfl⟩
  intro x hx y hy
  match x, y with
  | dot i, y => exact (hdot i hx hy).symm
  | x, dot i => exact hdot i hy hx
  | word v, word w =>
    rcases le_total v.length w.length with h | h
    · rw [key v w hx hy h]
    · rw [key w v hy hx h]

/-- The words form a connected set, and removing the empty word from the whole space leaves a
totally disconnected set. -/
theorem connected_words :
    IsConnected (range (word (s := s))) ∧ IsTotallyDisconnected ({word []}ᶜ : Set s.Space) :=
  ⟨⟨⟨_, [], rfl⟩, s.isPreconnected_words⟩, s.isTotallyDisconnected_nonempty⟩

/-- The space of words has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet s.Space :=
  ⟨⟨{word []}, countable_singleton _, s.isTotallyDisconnected_nonempty⟩⟩

private theorem subset_words {C : Set s.Space} (hC : IsPreconnected C) :
    C ⊆ range word ∨ C.Subsingleton := by
  by_cases h : ∃ i, dot i ∈ C
  · obtain ⟨i, hi⟩ := h
    exact .inr (subsingleton_singleton.anti
      (hC.subset_isClopen ⟨isClosed_singleton, s.dot_open i⟩ ⟨_, hi, rfl⟩))
  · refine .inl fun x hx ↦ ?_
    match x with
    | dot i => exact (h ⟨i, hx⟩).elim
    | word w => exact ⟨w, rfl⟩

/-- Every path in the space of words is constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace s.Space :=
  totallyPathDisconnectedSpace_of_dispersion s.isPreconnected_words ⟨[], rfl⟩
    (fun C hC ↦ s.isTotallyDisconnected_nonempty C fun _ h ↦ (hC h).2) fun _ ↦ s.subset_words

/-- An auxiliary point is open and closed, so the space of words is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace s.Space := by
  intro h
  have := IsClopen.eq_univ ⟨isClosed_singleton, s.dot_open 0⟩ (singleton_nonempty _)
  exact s.dot_ne_word 0 [] (this ▸ mem_univ (word []) : word [] ∈ ({dot 0} : Set s.Space)).symm

/-- The empty word has no connected neighbourhood. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace s.Space := by
  intro h
  have h1 : connectedComponent (word [] : s.Space) ∈ 𝓝 (word []) :=
    isOpen_connectedComponent.mem_nhds mem_connectedComponent
  obtain ⟨i, hi⟩ := (s.tendsto_dot.eventually h1).exists
  exact s.dot_ne_word i [] (isPreconnected_connectedComponent.subset_isClopen
    ⟨isClosed_singleton, s.dot_open i⟩ ⟨_, hi, rfl⟩ mem_connectedComponent).symm

omit [T1Space B] in
/-- If there are letters, then the space of words is not totally disconnected. -/
theorem not_totallyDisconnectedSpace [Nonempty s.Letter] : ¬TotallyDisconnectedSpace s.Space := by
  intro h
  have := s.isPreconnected_words.subsingleton ⟨[], rfl⟩ ⟨[Classical.arbitrary _], rfl⟩
  simp at this

omit [T1Space B] in
/-- If there are letters, then the space of words is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace [Nonempty s.Letter] :
    ¬FunctionallyHausdorffSpace s.Space := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h (word [Classical.arbitrary _])
    (word []) (by simp)
  exact hf (s.same f _)

omit [T1Space B] in
/-- A continuous real function takes one value on all words and the auxiliary sequence converges
to it. -/
theorem pseudocompactSpace : PseudocompactSpace s.Space := by
  refine ⟨fun f ↦ ?_⟩
  have ht : Tendsto (fun i ↦ f (dot i)) atTop (𝓝 (f (word []))) :=
    (f.continuous.tendsto _).comp s.tendsto_dot
  have hr : range f ⊆ range (fun i ↦ f (dot i)) ∪ {f (word [])} := by
    rintro _ ⟨i | w, rfl⟩
    · exact .inl ⟨i, rfl⟩
    · exact .inr (s.same f w)
  exact ⟨(ht.bddAbove_range.union (bddAbove_singleton)).mono hr,
    (ht.bddBelow_range.union (bddBelow_singleton)).mono hr⟩

omit [T1Space B] in
/-- A space of words has isolated points, so it is not meagre. -/
theorem not_isMeagre : ¬IsMeagre (univ : Set s.Space) :=
  not_isMeagre_univ_of_isolated (s.dot_open 0)

omit [T1Space B] in
/-- The space of words has the cardinality of the set of letters if that is infinite. -/
theorem mk_space [Infinite s.Letter] : #s.Space = #s.Letter := by
  have : #s.Space = #(ℕ ⊕ List s.Letter) := mk_congr
    { toFun := fun | dot i => .inl i | word w => .inr w
      invFun := Sum.elim dot word
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [this, mk_sum, mk_list_eq_mk]
  simp [add_eq_right (aleph0_le_mk s.Letter) (aleph0_le_mk s.Letter)]

omit [T1Space B] in
/-- Endings with isolated letters give disjoint open sets. -/
theorem countable_of_countableChainCondition (h : ∀ S : Set (Set s.Space),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) {A : Set s.Letter}
    (hA : ∀ a ∈ A, IsClopen {a.val}) : A.Countable := by
  let f : A → Set s.Space := fun a ↦ s.cone univ {a.val.val} []
  have hm (a : A) : word [a.val] ∈ f a := Or.inl ⟨rfl, rfl⟩
  have hd (a b : A) (z) (ha : z ∈ f a) (hb : z ∈ f b) : a = b := by
    match z with
    | dot _ => exact ha.elim
    | word v =>
      obtain ⟨u, c, hc, rfl⟩ := s.exists_of_over (show s.over univ {a.val.val} [] v from ha)
      obtain ⟨u', c', hc', h⟩ := s.exists_of_over (show s.over univ {b.val.val} [] _ from hb)
      have h1 := (List.cons.inj (List.append_inj_right' h (by simp))).1
      exact Subtype.ext (Subtype.ext (hc.symm.trans ((congrArg Subtype.val h1).trans hc')))
  have hf : Function.Injective f := fun a b hab ↦ hd a b _ (hm a) (hab ▸ hm a)
  have := (h (range f) (by
    rintro _ ⟨a, rfl⟩
    exact ⟨(s.isOpen_ending (hA a a.property) (fun e he ↦ a.val.property e he.symm) []).1,
      _, hm a⟩) (by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hn
    exact disjoint_left.mpr fun z hz hz' ↦ hn (congrArg f (hd a b z hz hz')))).to_subtype
  exact (rangeFactorization_injective.mpr hf).countable

omit [T1Space B] in
/-- If open sets around the letters can be chosen such that every letter lies in finitely many of
them, then the space of words is metacompact. -/
theorem metacompactSpace {O : s.Letter → Set B} (ho : ∀ a, IsOpen (O a) ∧ a.val ∈ O a)
    (hf : ∀ b : s.Letter, {a | b.val ∈ O a}.Finite) : MetacompactSpace s.Space := by
  let P : s.Space → Set s.Space
    | dot i => {dot i}
    | word [] => univ
    | word (a :: w) => s.cone univ (O a) w
  refine metacompactSpace_of_pointFinite_nhds (O := P) ?_ ?_
  · rintro (i | (_ | ⟨a, w⟩))
    · exact ⟨s.dot_open i, rfl⟩
    · exact ⟨isOpen_univ, trivial⟩
    · exact ⟨s.isOpen_ending' (ho a).1 w, Or.inl ⟨rfl, (ho a).2⟩⟩
  · rintro (i | v)
    · refine (toFinite {dot i, word []}).subset ?_
      rintro (j | (_ | ⟨a, w⟩)) h
      · exact Or.inl (show dot i = dot j from h).symm
      · exact Or.inr rfl
      · exact h.elim
    · induction v with
      | nil =>
        refine (finite_singleton (word [])).subset ?_
        rintro (j | (_ | ⟨a, w⟩)) h
        · exact (s.dot_ne_word _ _ (show word [] = dot j from h).symm).elim
        · rfl
        · exact h.elim
      | cons b v ih =>
        refine (ih.union ((hf b).image fun a ↦ word (a :: v))).subset ?_
        rintro (j | (_ | ⟨a, w⟩)) h
        · exact (s.dot_ne_word _ _ (show word (b :: v) = dot j from h).symm).elim
        · exact Or.inl trivial
        · rcases h with ⟨rfl, h⟩ | ⟨-, h⟩
          · exact Or.inr ⟨a, h, rfl⟩
          · exact Or.inl h

omit [T1Space B] in
/-- The one-letter words over a closed set missing the ends form a closed set. -/
theorem isClosed_letters {V : Set B} (hV : IsClosed V) (he : ∀ e, s.pole e ∉ V) :
    IsClosed ((fun a : s.Letter ↦ (word [a] : s.Space)) '' {a | a.val ∈ V}) := by
  obtain ⟨n, hn⟩ := s.avoid hV he
  refine isOpen_compl_iff.mp (Basic.isOpen (n := n) ⟨fun w ↦ ?_, ?_, ?_, ?_⟩)
  · match w with
    | [] =>
      convert hV.isOpen_compl.preimage (continuous_subtypeVal (p := fun a ↦ ∀ e, a ≠ s.pole e))
      ext a
      simp [fiber]
    | b :: w =>
      convert isOpen_univ
      ext a
      simp [fiber]
  · rintro w - a ha ⟨b, hb, h⟩
    obtain rfl : b = a := (List.cons.inj (word.inj h)).1
    exact disjoint_left.mp (hn true) ha hb
  · rintro - w a ha ⟨b, hb, h⟩
    obtain rfl : b = a := (List.cons.inj (word.inj h)).1
    exact disjoint_left.mp (hn false) ha hb
  · rintro - i - ⟨b, hb, h⟩
    exact s.dot_ne_word _ _ h.symm

omit [T1Space B] in
/-- One-letter words, as a continuous map on the block. -/
theorem exists_continuous_letters :
    ∃ f : B → s.Space, Continuous f ∧ ∀ a : s.Letter, f a = word [a] :=
  ⟨s.attach [], s.continuous_attach [], s.attach_letter []⟩

omit [T1Space B] in
private theorem isClosed_letters_of_range {ι : Type*} {p : ι → B} (hp : ∀ i e, p i ≠ s.pole e)
    (hc : ∀ S ⊆ range p, IsClosed S) :
    ∀ S ⊆ range fun i ↦ (word [⟨p i, hp i⟩] : s.Space), IsClosed S := by
  intro S hS
  convert s.isClosed_letters (V := p '' {i | word [⟨p i, hp i⟩] ∈ S})
    (hc _ (image_subset_range _ _))
    (by rintro e ⟨i, -, h⟩; exact hp i e h) using 1
  ext z
  constructor
  · intro hz
    obtain ⟨i, rfl⟩ := hS hz
    exact ⟨⟨p i, hp i⟩, ⟨i, hz, rfl⟩, rfl⟩
  · rintro ⟨⟨_, _⟩, ⟨i, hi, rfl⟩, rfl⟩
    exact hi

omit [T1Space B] in
/-- A sequence of letters whose subsets are closed in the block, and whose neighbourhoods are
tangled there, prevents countable paracompactness of the space of words. -/
theorem not_countablyParacompactSpace {p : ℕ → B} (hi : Function.Injective p)
    (hp : ∀ i e, p i ≠ s.pole e) (hc : ∀ S ⊆ range p, IsClosed S)
    (ht : ∀ W : ℕ → Set B, (∀ n, IsOpen (W n) ∧ p n ∈ W n) →
      ∃ y, ∀ V ∈ 𝓝 y, ∃ᶠ n in atTop, (W n ∩ V).Nonempty) :
    ¬CountablyParacompactSpace s.Space := by
  have hf : s.attach [] ∘ p = fun i ↦ (word [⟨p i, hp i⟩] : s.Space) :=
    funext fun i ↦ s.attach_letter [] ⟨p i, hp i⟩
  refine not_countablyParacompactSpace_of_tangled (s.continuous_attach []) ht ?_ ?_ <;> rw [hf]
  · exact fun i j h ↦ hi (by simpa using h)
  · exact s.isClosed_letters_of_range hp hc

omit [T1Space B] in
/-- If the space of words is metacompact, then families of letters whose subsets are closed in the
block expand to point-finite families of open sets. -/
theorem exists_expansion [MetacompactSpace s.Space] {ι : Type*} {p : ι → B}
    (hi : Function.Injective p) (hp : ∀ i e, p i ≠ s.pole e) (hc : ∀ S ⊆ range p, IsClosed S) :
    ∃ W : ι → Set B, (∀ i, IsOpen (W i) ∧ p i ∈ W i) ∧ ∀ x, {i | x ∈ W i}.Finite := by
  obtain ⟨W, hW, hf⟩ := exists_pointFinite_expansion (p := fun i ↦ (word [⟨p i, hp i⟩] : s.Space))
    (fun i j h ↦ hi (by simpa using h)) (s.isClosed_letters_of_range hp hc)
  refine ⟨fun i ↦ s.attach [] ⁻¹' W i, fun i ↦ ⟨(hW i).1.preimage (s.continuous_attach []), ?_⟩,
    fun x ↦ hf _⟩
  exact mem_preimage.mpr (s.attach_letter [] ⟨p i, hp i⟩ ▸ (hW i).2)

omit [T1Space B] in
/-- The space of words is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace s.Space := by
  intro h
  obtain ⟨i, hi⟩ := (h.eventually_eq_of_tendsto _ _ s.tendsto_dot).exists
  exact s.dot_ne_word _ _ hi

end TopologyByExample.BlockWords.Block
