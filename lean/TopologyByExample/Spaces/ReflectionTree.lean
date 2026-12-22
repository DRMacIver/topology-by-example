/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperVietorisFinite
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# A homogeneous tree of copies of a space

The points of `ReflectionTree K` are the words in the letters `K` without equal neighbouring
letters. A letter `x` acts on a word by removing the first letter if it is `x`, and by adding `x` in
front otherwise. These involutions generate the free product of copies of the group with two
elements indexed by `K`, acting regularly on the words.

For each word `w`, the letters send `K` to the neighbours of `w`. The topology is the finest one
making all these maps continuous. Then `ReflectionTree K` is homogeneous. If `K` is compact
Hausdorff, it is compactly generated. If `K` is a `T₁` space without nontrivial convergent
sequences, so is `ReflectionTree K`. For `K = βℕ` it is not pseudoradial.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

universe u

namespace TopologyByExample

/-- Words without equal neighbouring letters. -/
structure ReflectionTree (K : Type u) where
  /-- The list of letters. -/
  word : List K
  /-- Neighbouring letters are different. -/
  chain : word.IsChain (· ≠ ·)

namespace ReflectionTree

variable {K : Type u}

@[ext] theorem ext {v w : ReflectionTree K} (h : v.word = w.word) : v = w := by
  cases v
  cases w
  congr

/-- The empty word. -/
def nil : ReflectionTree K := ⟨[], List.isChain_nil⟩

open Classical in
/-- Remove the first letter if it is `x`, and add `x` in front otherwise. -/
noncomputable def act (x : K) (w : ReflectionTree K) : ReflectionTree K :=
  match w with
  | ⟨[], _⟩ => ⟨[x], List.isChain_singleton x⟩
  | ⟨y :: t, h⟩ =>
    if e : x = y then ⟨t, h.tail⟩ else ⟨x :: y :: t, List.isChain_cons_cons.mpr ⟨e, h⟩⟩

theorem act_nil (x : K) : act x nil = ⟨[x], List.isChain_singleton x⟩ := rfl

theorem act_cons_self (x : K) (t : List K) (h : (x :: t).IsChain (· ≠ ·)) :
    act x ⟨x :: t, h⟩ = ⟨t, h.tail⟩ := by simp [act]

theorem act_cons_ne {x y : K} (e : x ≠ y) (t : List K) (h : (y :: t).IsChain (· ≠ ·)) :
    act x ⟨y :: t, h⟩ = ⟨x :: y :: t, List.isChain_cons_cons.mpr ⟨e, h⟩⟩ := by simp [act, e]

/-- Adding an allowed letter is the action of that letter. -/
theorem act_tail (x : K) (t : List K) (h : (x :: t).IsChain (· ≠ ·)) :
    act x ⟨t, h.tail⟩ = ⟨x :: t, h⟩ := by
  cases t with
  | nil => rfl
  | cons y t => exact act_cons_ne (List.isChain_cons_cons.mp h).1 _ _

theorem act_act (x : K) (w : ReflectionTree K) : act x (act x w) = w := by
  rcases w with ⟨_ | ⟨y, t⟩, h⟩
  · exact act_cons_self _ _ _
  · by_cases e : x = y
    · subst e
      rw [act_cons_self, act_tail]
    · rw [act_cons_ne e, act_cons_self]

theorem act_left_injective (w : ReflectionTree K) : Function.Injective (act · w) := by
  intro x y h
  rcases w with ⟨_ | ⟨z, t⟩, hw⟩
  · simpa [act] using h
  · by_cases hx : x = z <;> by_cases hy : y = z
    · rw [hx, hy]
    · have := congrArg (List.length ∘ word) h
      simp [act, hx, hy] at this
      omega
    · have := congrArg (List.length ∘ word) h
      simp [act, hx, hy] at this
      omega
    · simpa [act, hx, hy] using h

/-- Act by all letters of a list, the last one first. -/
noncomputable def apply (l : List K) (w : ReflectionTree K) : ReflectionTree K := l.foldr act w

theorem apply_cons (x : K) (l : List K) (w : ReflectionTree K) :
    apply (x :: l) w = act x (apply l w) := rfl

/-- Every word is moved to every other word by some list of letters. -/
theorem exists_apply_eq (v w : ReflectionTree K) : ∃ l, apply l v = w := by
  have h0 (w : ReflectionTree K) : apply w.word nil = w := by
    rcases w with ⟨l, h⟩
    induction l with
    | nil => rfl
    | cons x t ih => rw [apply_cons, ih h.tail, act_tail]
  have h1 (l m : List K) (u : ReflectionTree K) : apply (l ++ m) u = apply l (apply m u) :=
    List.foldr_append
  have h2 (l : List K) (u : ReflectionTree K) : apply l.reverse (apply l u) = u := by
    induction l with
    | nil => rfl
    | cons x t ih =>
      rw [List.reverse_cons, h1, apply_cons]
      change apply t.reverse (act x (act x (apply t u))) = u
      rw [act_act, ih]
  refine ⟨w.word ++ v.word.reverse, ?_⟩
  rw [h1]
  nth_rw 2 [← h0 v]
  rw [h2, h0]

/-- The map commuting with all letters that sends the empty word to `v`. -/
noncomputable def shift (v w : ReflectionTree K) : ReflectionTree K := apply w.word v

theorem shift_nil (v : ReflectionTree K) : shift v nil = v := rfl

theorem shift_act (v : ReflectionTree K) (x : K) (w : ReflectionTree K) :
    shift v (act x w) = act x (shift v w) := by
  rcases w with ⟨_ | ⟨y, t⟩, h⟩
  · rfl
  · by_cases e : x = y
    · subst e
      rw [act_cons_self]
      exact (act_act x _).symm
    · rw [act_cons_ne e]
      rfl

theorem shift_apply (v : ReflectionTree K) (l : List K) (w : ReflectionTree K) :
    shift v (apply l w) = apply l (shift v w) := by
  induction l with
  | nil => rfl
  | cons x t ih => rw [apply_cons, shift_act, ih, apply_cons]

theorem eq_of_commute {f : ReflectionTree K → ReflectionTree K}
    (hf : ∀ l w, f (apply l w) = apply l (f w)) (h : f nil = nil) (w : ReflectionTree K) :
    f w = w := by
  obtain ⟨l, rfl⟩ := exists_apply_eq nil w
  rw [hf, h]

/-- The shifts are permutations. -/
theorem exists_shift_inverse (v : ReflectionTree K) :
    ∃ u : ReflectionTree K, (∀ w, shift u (shift v w) = w) ∧ ∀ w, shift v (shift u w) = w := by
  have H (v : ReflectionTree K) : ∃ u : ReflectionTree K, ∀ w, shift v (shift u w) = w := by
    obtain ⟨l, hl⟩ := exists_apply_eq v nil
    refine ⟨apply l nil, eq_of_commute (f := fun w ↦ shift v (shift (apply l nil) w))
      (fun m w ↦ by simp only [shift_apply]) ?_⟩
    change shift v (apply l nil) = nil
    rw [shift_apply, shift_nil, hl]
  obtain ⟨u, hu⟩ := H v
  obtain ⟨u', hu'⟩ := H u
  refine ⟨u, fun w ↦ ?_, hu⟩
  rw [← hu' w, hu, hu']

variable [TopologicalSpace K]

noncomputable instance : TopologicalSpace (ReflectionTree K) :=
  ⨆ w : ReflectionTree K, TopologicalSpace.coinduced (act · w) inferInstance

theorem isOpen_iff {U : Set (ReflectionTree K)} :
    IsOpen U ↔ ∀ w, IsOpen {x | act x w ∈ U} := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]
  rfl

theorem continuous_act (w : ReflectionTree K) : Continuous (act · w) :=
  continuous_def.mpr fun _ hU ↦ isOpen_iff.mp hU w

theorem continuous_shift (v : ReflectionTree K) : Continuous (shift v) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun w ↦ ?_
  simpa only [mem_preimage, shift_act] using isOpen_iff.mp hU (shift v w)

/-- Any two words are exchanged by a homeomorphism. -/
theorem exists_homeomorph (v w : ReflectionTree K) :
    ∃ h : ReflectionTree K ≃ₜ ReflectionTree K, h v = w := by
  have H (v : ReflectionTree K) : ∃ h : ReflectionTree K ≃ₜ ReflectionTree K, h nil = v := by
    obtain ⟨u, h1, h2⟩ := exists_shift_inverse v
    exact ⟨⟨⟨shift v, shift u, h1, h2⟩, continuous_shift v, continuous_shift u⟩, rfl⟩
  obtain ⟨f, rfl⟩ := H v
  obtain ⟨g, rfl⟩ := H w
  exact ⟨f.symm.trans g, by simp⟩

instance instT1Space [T1Space K] : T1Space (ReflectionTree K) := by
  refine ⟨fun v ↦ ⟨isOpen_iff.mpr fun w ↦ ?_⟩⟩
  have : {x | act x w ∈ ({v} : Set (ReflectionTree K))}.Subsingleton := fun x hx y hy ↦
    act_left_injective w (hx.trans hy.symm)
  exact this.isClosed.isOpen_compl

instance instCompactlyGeneratedSpace [CompactSpace K] [T2Space K] :
    CompactlyGeneratedSpace (ReflectionTree K) := by
  refine compactlyGeneratedSpace_of_isOpen fun U h ↦ isOpen_iff.mpr fun w ↦ ?_
  exact h K (act · w) (continuous_act w)

/-- The words whose letters in even position lie in the set assigned to the rest of the word. -/
def Good (V : List K → Set K) : List K → Prop
  | [] => True
  | [_] => False
  | x :: z :: t => Good V t ∧ x ∈ V (z :: t)

theorem isClosed_good {V : List K → Set K} (ho : ∀ l, IsClosed (V l))
    (hV : ∀ z t, z ∈ V (z :: t)) : IsClosed {w : ReflectionTree K | Good V w.word} := by
  refine ⟨isOpen_iff.mpr ?_⟩
  rintro ⟨_ | ⟨z, t⟩, h⟩
  · convert isOpen_univ using 1
    ext x
    simp [act, Good]
  · by_cases hg : Good V t
    · convert (ho (z :: t)).isOpen_compl using 1
      ext x
      by_cases e : x = z
      · subst e
        simp [act, hg, hV]
      · simp [act, e, Good, hg]
    · convert isOpen_univ using 1
      ext x
      by_cases e : x = z
      · simp [act, e, hg]
      · simp [act, e, Good, hg]

theorem isOpen_good {V : List K → Set K} (ho : ∀ l, IsOpen (V l))
    (hV : ∀ z t, z ∈ V (z :: t)) : IsOpen {w : ReflectionTree K | Good V w.word} := by
  refine isOpen_iff.mpr ?_
  rintro ⟨_ | ⟨z, t⟩, h⟩
  · convert isOpen_empty using 1
    ext x
    simp [act, Good]
  · by_cases hg : Good V t
    · convert ho (z :: t) using 1
      ext x
      by_cases e : x = z
      · subst e
        simp [act, hg, hV]
      · simp [act, e, Good, hg]
    · convert isOpen_empty using 1
      ext x
      by_cases e : x = z
      · simp [act, e, hg]
      · simp [act, e, Good, hg]

/-- If every point of `K` has arbitrarily small clopen neighbourhoods, so has the empty word. -/
theorem exists_isClopen_subset (hK : IsTopologicalBasis {s : Set K | IsClopen s})
    {W : Set (ReflectionTree K)} (hW : IsOpen W) (h0 : nil ∈ W) :
    ∃ U, IsClopen U ∧ nil ∈ U ∧ U ⊆ W := by
  have hex (l : List K) : ∃ V : Set K, IsClopen V ∧ (∀ z t, l = z :: t → z ∈ V) ∧
      ∀ z t (_ : l = z :: t) (hl : (z :: t).IsChain (· ≠ ·)),
        (⟨t, hl.tail⟩ : ReflectionTree K) ∈ W → ∀ x ∈ V, act x ⟨z :: t, hl⟩ ∈ W := by
    rcases l with _ | ⟨z, t⟩
    · exact ⟨univ, isClopen_univ, by simp, by simp⟩
    by_cases h : ∃ hl : (z :: t).IsChain (· ≠ ·), (⟨t, hl.tail⟩ : ReflectionTree K) ∈ W
    · obtain ⟨hl, ht⟩ := h
      obtain ⟨V, hV, hz, hVW⟩ := hK.exists_subset_of_mem_open
        (show z ∈ {x | act x ⟨z :: t, hl⟩ ∈ W} by rwa [mem_ofPred_eq, act_cons_self])
        (isOpen_iff.mp hW ⟨z :: t, hl⟩)
      refine ⟨V, hV, ?_, ?_⟩
      · rintro _ _ ⟨⟩
        exact hz
      · rintro _ _ ⟨⟩ _ _ x hx
        exact hVW hx
    · refine ⟨univ, isClopen_univ, by simp, ?_⟩
      rintro _ _ ⟨⟩ hl ht
      exact absurd ⟨hl, ht⟩ h
  choose V hV hz hVW using hex
  refine ⟨{w | Good V w.word}, ⟨isClosed_good (fun l ↦ (hV l).isClosed) fun z t ↦ hz _ z t rfl,
    isOpen_good (fun l ↦ (hV l).isOpen) fun z t ↦ hz _ z t rfl⟩, trivial, ?_⟩
  suffices H : ∀ n l (h : l.IsChain (· ≠ ·)), l.length ≤ n → Good V l →
      (⟨l, h⟩ : ReflectionTree K) ∈ W from fun w hw ↦ H _ _ w.chain le_rfl hw
  intro n
  induction n with
  | zero =>
    intro l h hl _
    obtain rfl := List.length_eq_zero_iff.mp (Nat.le_zero.mp hl)
    exact h0
  | succ n ih =>
    rintro (_ | ⟨x, _ | ⟨z, t⟩⟩) h hl hg
    · exact h0
    · exact hg.elim
    · have := ih t h.tail.tail (by simp at hl; omega) hg.1
      have := hVW _ z t rfl h.tail this x hg.2
      rwa [act_tail x (z :: t) h] at this

/-- The tree of a space with a clopen base has a clopen base. -/
theorem zeroDimensionalSpace (hK : IsTopologicalBasis {s : Set K | IsClopen s}) :
    IsTopologicalBasis {s : Set (ReflectionTree K) | IsClopen s} := by
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun w W hw hW ↦ ?_
  obtain ⟨h, rfl⟩ := exists_homeomorph nil w
  obtain ⟨U, hU, h0, hUW⟩ := exists_isClopen_subset hK (hW.preimage h.continuous) hw
  refine ⟨h.symm ⁻¹' U, hU.preimage h.symm.continuous, by simpa using h0, fun v hv ↦ ?_⟩
  simpa using hUW hv

/-- No infinite set of words converges to the empty word, if this is so for letters. -/
theorem exists_isOpen_infinite_diff [T1Space K]
    (hK : ∀ (E : Set K), E.Infinite → ∀ z, ∃ V, IsOpen V ∧ z ∈ V ∧ (E \ V).Infinite)
    {S : Set (ReflectionTree K)} (hS : S.Infinite) (h0 : nil ∉ S) :
    ∃ U, IsOpen U ∧ nil ∈ U ∧ (S \ U).Infinite := by
  classical
  let E : List K → Set K := fun l ↦
    match l with
    | [] => ∅
    | z :: t => {x | x ≠ z ∧ ∃ w ∈ S, w.word = x :: z :: t}
  by_cases hE : ∃ z t, (E (z :: t)).Infinite
  · obtain ⟨z, t, hE⟩ := hE
    obtain ⟨V, hVo, hzV, hEV⟩ := hK _ hE z
    let W : List K → Set K := fun l ↦ if l = z :: t then V else univ
    refine ⟨{w | Good W w.word}, isOpen_good (fun l ↦ ?_) (fun y s ↦ ?_), trivial, ?_⟩
    · by_cases e : l = z :: t <;> simp [W, e, hVo]
    · by_cases e : y :: s = z :: t
      · obtain ⟨rfl, rfl⟩ := List.cons.inj e
        simpa [W] using hzV
      · simp [W, e]
    · have hex (x : E (z :: t)) : ∃ w ∈ S, w.word = x.val :: z :: t := x.property.2
      refine Set.Infinite.mono (s := {w | w ∈ S ∧ ∃ x ∈ E (z :: t) \ V, w.word = x :: z :: t})
        ?_ ?_
      · rintro w ⟨hw, x, hx, he⟩
        refine ⟨hw, fun hg ↦ hx.2 ?_⟩
        rw [mem_ofPred_eq, he] at hg
        simpa [W] using hg.2
      · refine Set.Infinite.of_image (fun w ↦ w.word.head?) ?_
        refine (hEV.image (Option.some_injective K).injOn).mono ?_
        rintro _ ⟨x, hx, rfl⟩
        obtain ⟨w, hw, he⟩ := hex ⟨x, hx.1⟩
        exact ⟨w, ⟨hw, x, hx, he⟩, by simp [he]⟩
  · push Not at hE
    let W : List K → Set K := fun l ↦ (E l)ᶜ
    refine ⟨{w | Good W w.word}, isOpen_good (fun l ↦ ?_) (fun y s ↦ ?_), trivial, ?_⟩
    · cases l with
      | nil => simp [W, E]
      | cons z t => exact (hE z t).isClosed.isOpen_compl
    · simp [W, E]
    · refine hS.mono fun w hw ↦ ⟨hw, fun hg ↦ ?_⟩
      rcases w with ⟨_ | ⟨x, _ | ⟨z, t⟩⟩, h⟩
      · exact h0 hw
      · exact hg
      · exact hg.2 ⟨(List.isChain_cons_cons.mp h).1, _, hw, rfl⟩

/-- The tree has only trivial convergent sequences if this is so for the letters. -/
theorem sequentiallyDiscrete [T1Space K]
    (hK : ∀ (E : Set K), E.Infinite → ∀ z, ∃ V, IsOpen V ∧ z ∈ V ∧ (E \ V).Infinite) :
    SequentiallyDiscreteSpace (ReflectionTree K) := by
  have key (s : ℕ → ReflectionTree K) (hs : Tendsto s atTop (𝓝 nil)) :
      ∀ᶠ n in atTop, s n = nil := by
    have hfin : (range s \ {nil}).Finite := by
      by_contra hinf
      obtain ⟨U, hU, h0, hd⟩ := exists_isOpen_infinite_diff hK hinf fun h ↦ h.2 rfl
      refine hd ?_
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hs (hU.mem_nhds h0))
      refine ((finite_Iio N).image s).subset ?_
      rintro _ ⟨⟨⟨n, rfl⟩, -⟩, hn⟩
      exact mem_image_of_mem s (not_le.mp fun h ↦ hn (hN n h))
    filter_upwards [hs (hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)] with n hn
    by_contra h
    exact hn ⟨mem_range_self n, h⟩
  refine ⟨fun s x hs ↦ ?_⟩
  obtain ⟨h, rfl⟩ := exists_homeomorph nil x
  have := key (h.symm ∘ s) (by simpa using (h.symm.continuous.tendsto (h nil)).comp hs)
  exact this.mono fun n hn ↦ by simpa using congrArg h hn

/-- A countable set in a sequentially discrete space is closed under well-ordered limits. -/
theorem chainClosed_of_countable {X : Type u} [TopologicalSpace X] [SequentiallyDiscreteSpace X]
    {A : Set X} (hA : A.Countable) : RadialMore.ChainClosed A := by
  intro S _ _ _ hS x hx
  have : Countable S := (hA.mono hS).to_subtype
  obtain ⟨s, hs⟩ := exists_seq_tendsto (atTop : Filter S)
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ x (hx.comp hs)).exists
  exact hn ▸ hS (s n).property

/-- A countable set of letters that is not closed prevents pseudoradiality. -/
theorem not_pseudo [SequentiallyDiscreteSpace (ReflectionTree K)] {A : Set K}
    (hA : A.Countable) (hc : ¬ IsClosed A) : ¬ RadialMore.Pseudo (ReflectionTree K) := by
  intro h
  refine hc ?_
  have := (h.out _ (chainClosed_of_countable (hA.image (act · nil)))).preimage
    (continuous_act nil)
  rwa [preimage_image_eq _ (act_left_injective nil)] at this

end ReflectionTree

/-- The reflection tree of `βℕ`. -/
abbrev BetaReflectionTree : Type := ReflectionTree (Ultrafilter ℕ)

namespace BetaReflectionTree

theorem homogeneousSpace : HomogeneousSpace BetaReflectionTree :=
  ⟨ReflectionTree.exists_homeomorph⟩

theorem compactlyGeneratedSpace : CompactlyGeneratedSpace BetaReflectionTree := inferInstance

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace BetaReflectionTree := by
  refine ReflectionTree.sequentiallyDiscrete fun E hE z ↦ ?_
  by_contra! h
  have : Infinite E := hE.to_subtype
  let e := Infinite.natEmbedding E
  refine UpperVietorisFinite.not_hasNontrivialConvergentSequence_betaNat
    ⟨fun n ↦ (e n).val, z, Subtype.val_injective.comp e.injective, ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  refine tendsto_nhds.mpr fun V hV hz ↦ ?_
  refine ((h V hV hz).preimage (Subtype.val_injective.comp e.injective).injOn).subset ?_
  exact fun n hn ↦ ⟨(e n).property, hn⟩

theorem zeroDimensionalSpace : ZeroDimensionalSpace BetaReflectionTree :=
  zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (ReflectionTree.zeroDimensionalSpace isTopologicalBasis_isClopen)

theorem mk_le : #BetaReflectionTree ≤ 2 ^ 𝔠 := by
  have h1 : #(Ultrafilter ℕ) ≤ 2 ^ 𝔠 := by
    have : Function.Injective fun u : Ultrafilter ℕ ↦ {s | s ∈ u} :=
      fun u v h ↦ Ultrafilter.ext fun s ↦ Set.ext_iff.mp h s
    simpa using mk_le_of_injective this
  have h2 : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor 𝔠).le
  refine (mk_le_of_injective (f := ReflectionTree.word) fun _ _ ↦ ReflectionTree.ext).trans ?_
  exact (mk_list_le_max _).trans (max_le h2 h1)

theorem not_pseudoradial : ¬ RadialMore.Pseudo BetaReflectionTree := by
  refine ReflectionTree.not_pseudo (A := range (pure : ℕ → Ultrafilter ℕ))
    (countable_range _) fun h ↦ ?_
  have := h.closure_eq.symm.trans denseRange_pure.closure_range
  obtain ⟨n, hn⟩ := this.ge (mem_univ (hyperfilter ℕ))
  refine notMem_hyperfilter_of_finite (finite_singleton n) ?_
  rw [← Ultrafilter.mem_coe, ← hn]
  exact mem_pure.mpr rfl

instance nonempty : Nonempty BetaReflectionTree := ⟨ReflectionTree.nil⟩

end BetaReflectionTree

end TopologyByExample
