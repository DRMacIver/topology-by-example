/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SourceVariants
public import TopologyByExample.Axioms.Independence.Constructibility
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Combinatorics.Colex
import Mathlib.Data.Multiset.DershowitzManna
import Mathlib.SetTheory.Ordinal.Enum
import Mathlib.Tactic.DeriveCountable

/-!
# Uniform ultrafilters extending a countably complete filter, under constructibility

Let `κ` be an infinite cardinal on which every countably complete ultrafilter is principal. Hart
and van Mill ask whether every countably complete filter on `κ⁺` whose members all have size `κ⁺`
is contained in `2 ^ 2 ^ κ⁺` uniform ultrafilters (`TBE-OP-11776`). We prove that it is when every
set is constructible, a hypothesis certified consistent with ZFC by
`TopologyByExample.Forcing.axLConsistentWithZFC`.

## Main results

* `proved`: the axiom of constructibility implies
  `SourceVariants.HartVanMillFilterUltrafilterCountNoCountablyCompleteUltrafilter`.
* `consistent`: the certificate for the hypothesis.
* `of_avoid`: the statement follows in ZFC from `AllAvoid`, that is from a stationary set of points
  of countable cofinality in each successor cardinal, together with cofinal subsets of all smaller
  ordinals none of which has a limit point in the stationary set.
* `allAvoid_of_constructible`: this principle holds when every set is constructible.

## Method

Walks along the cofinal subsets, with Fodor's lemma, split the filter into `κ⁺` positive pieces,
and ultrafilters on the index set of the pieces give distinct extensions.

The stationary set comes from a machine in place of fine structure. Terms name the constructible
sets by definitions over levels of the hierarchy with ordinal parameters. An instruction reads
finitely many ordinals and returns finitely many: the next level, the ordinals of the least term for
a witness to an existential formula in a level, or a bound for the closure of an ordinal under the
instructions of lower levels. Instructions are well-ordered by level, kind, ordinals and shape, and
a collapse of a set closed under the instructions before a given one preserves their outputs. For
an ordinal `α`, take the first instruction such that the closure under earlier ones of a smaller
ordinal and finitely many further ordinals is cofinal in `α`. The stationary set consists of the `α`
for which it is the first instruction of a level `μ + ω`.

The part on walks and the reduction `of_avoid` (up to the section on closure under instructions) is
adapted from an earlier partial formalization of the same problem by Codex (OpenAI's AI model),
working under the direction of Deklan Webster.

This file was written by Claude Opus (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp11776

open Cardinal Set Filter Order

/-! ### Counting extensions along walks -/

variable {X : Type} {F : Filter X}

private theorem lower
    (hc : ∀ s : Set X, #s < #X → sᶜ ∈ F)
    {I : Type} (g : X → I)
    (hg : ∀ i : I, ∃ᶠ x in F, g x = i) :
    #(Ultrafilter I) ≤ #{u : Ultrafilter X | (∀ A ∈ u, #A = #X) ∧ ∀ A ∈ F, A ∈ u} := by
  classical
  have hp (i : I) : ∃ u : Ultrafilter X, (u : Filter X) ≤ F ∧ {x | g x = i} ∈ u := by
    have hn : (F ⊓ 𝓟 {x | g x = i}).NeBot := frequently_mem_iff_neBot.mp (hg i)
    exact ⟨Ultrafilter.of _, (Ultrafilter.of_le _).trans inf_le_left,
      Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self _))⟩
  choose q hq hqg using hp
  have he (u : Ultrafilter I) : (Ultrafilter.bind u q : Filter X) ≤ F := by
    intro s hs
    change {i | s ∈ q i} ∈ u
    exact Eventually.of_forall fun i ↦ hq i hs
  have hm (u : Ultrafilter I) : (Ultrafilter.bind u q).map g = u := by
    apply Ultrafilter.coe_le_coe.mp
    intro s hs
    change {i | g ⁻¹' s ∈ q i} ∈ u
    exact mem_of_superset hs fun i hi ↦ mem_of_superset (hqg i) fun x hx ↦
      show g x ∈ s from (show g x = i from hx) ▸ hi
  have hu (u : Ultrafilter I) (A : Set X) (hA : A ∈ Ultrafilter.bind u q) : #A = #X :=
    (mk_set_le _).antisymm (le_of_not_gt fun h ↦
      Ultrafilter.compl_mem_iff_notMem.mp (he u (hc A h)) hA)
  refine mk_le_of_injective (f := fun u ↦ ⟨Ultrafilter.bind u q, hu u, fun _ hs ↦ he u hs⟩) ?_
  intro u v huv
  exact (hm u).symm.trans ((congrArg (Ultrafilter.map g) (Subtype.ext_iff.mp huv)).trans (hm v))

private theorem many [Infinite X] (hc : ∀ s : Set X, #s < #X → sᶜ ∈ F)
    {I : Type} (hi : #I = #X) (g : X → I) (hg : ∀ i : I, ∃ᶠ x in F, g x = i) :
    #{u : Ultrafilter X | (∀ A ∈ u, #A = #X) ∧ ∀ A ∈ F, A ∈ u} =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #X) := by
  have : Infinite I := aleph0_le_mk_iff.mp (hi.ge.trans' (aleph0_le_mk X))
  exact le_antisymm ((mk_set_le _).trans_eq mk_ultrafilter_of_infinite)
    ((show #(Ultrafilter I) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #X) by
      rw [mk_ultrafilter_of_infinite, hi]).ge.trans (lower hc g hg))

private def largeFilter (X : Type) [Infinite X] : Filter X where
  sets := {s | #(sᶜ : Set X) < #X}
  univ_sets := by simpa using aleph0_pos.trans_le (aleph0_le_mk X)
  sets_of_superset := fun h ht ↦ (mk_le_mk_of_subset (compl_subset_compl.mpr ht)).trans_lt h
  inter_sets := by
    intro s t hs ht
    change #((s ∩ t)ᶜ : Set X) < #X
    rw [compl_inter]
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_mk X) hs ht)

private theorem isLarge [Infinite X] (hF : ∀ A ∈ F, #A = #X) :
    (F ⊓ largeFilter X).NeBot := by
  refine inf_neBot_iff.mpr fun A ha B hb ↦ ?_
  by_contra h
  have hs : A ⊆ Bᶜ := fun x hx hy ↦ h ⟨x, hx, hy⟩
  exact ((hF _ ha).ge.trans (mk_le_mk_of_subset hs)).not_gt hb

private theorem large_count [Infinite X] (hreg : (#X).IsRegular) (hu : ℵ₀ < #X) :
    CountableInterFilter (largeFilter X) := by
  constructor
  intro S hs ha
  rw [sInter_eq_iInter]
  change #((⋂ s : S, s.val)ᶜ : Set X) < #X
  rw [compl_iInter]
  exact (card_iUnion_lt_iff_forall_of_isRegular hreg (hs.le_aleph0.trans_lt hu)).mpr
    fun s ↦ ha s.val s.property

variable {W : Type} [LinearOrder W] [WellFoundedLT W]

/-- A stationary set of points of countable cofinality and a cofinal sequence
at each ordinal with no limit points in the stationary set below that ordinal. -/
public structure AvoidingSequence (W : Type) [LinearOrder W] where
  /-- The stationary set. -/
  S : Set W
  /-- Stationarity of the chosen points. -/
  stat : IsStationary S
  /-- Countable cofinal sequences at those points. -/
  ladders : ∀ a ∈ S, ∃ l : ℕ → W, (∀ n, l n < a) ∧ ∀ i < a, ∃ n, i < l n
  /-- Sets along which to walk. -/
  C : W → Set W
  /-- Every point of a walk is below the previous one. -/
  below : ∀ b, C b ⊆ Iio b
  /-- Cofinality. -/
  cof : ∀ b, ∀ i < b, ∃ k ∈ C b, i ≤ k
  /-- Avoidance of limit points in the stationary set. -/
  avoids : ∀ a ∈ S, ∀ b > a, ∃ i < a, ∀ j ∈ C b, j < a → j ≤ i

variable (D : AvoidingSequence W)

private def step (i b : W) : W := by
  classical
  exact if h : i < b then wellFounded_lt.min {j ∈ D.C b | i ≤ j} (D.cof b i h) else b

private theorem walk {a : W} (ha : a ∈ D.S) (b : W) (hb : a ≤ b) :
    ∃ (n : ℕ) (i : W), i < a ∧ ∀ j, i < j → j < a → (step D j)^[n] b = a := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    rcases hb.eq_or_lt with rfl | h
    · obtain ⟨l, hl, -⟩ := D.ladders _ ha
      exact ⟨0, _, hl 0, fun _ _ _ ↦ rfl⟩
    obtain ⟨i, hi, hcut⟩ := D.avoids a ha b h
    let c := step D a b
    have hm : c ∈ D.C b ∧ a ≤ c := by
      unfold c
      rw [step, dite_eq_left h]
      exact wellFounded_lt.min_mem {j ∈ D.C b | a ≤ j} (D.cof b a h)
    obtain ⟨n, k, hk, hw⟩ := ih c (D.below b hm.1) hm.2
    refine ⟨n + 1, max i k, max_lt hi hk, fun j hj hja ↦ ?_⟩
    have hjb := hja.trans h
    have he : step D j b = c := by
      rw [step, dite_eq_left hjb]
      let T := {z ∈ D.C b | j ≤ z}
      have ht : T.Nonempty := D.cof b j hjb
      have hz := wellFounded_lt.min_mem T ht
      refine le_antisymm (le_of_not_gt (wellFounded_lt.not_lt_min T ⟨hm.1, hja.le.trans hm.2⟩))
        (le_of_not_gt ?_)
      have haz : a ≤ wellFounded_lt.min T ht :=
        le_of_not_gt fun hlt ↦ ((le_max_left _ _).trans_lt hj).not_ge
          (hz.2.trans (hcut _ hz.1 hlt))
      unfold c
      rw [step, dite_eq_left h]
      exact wellFounded_lt.not_lt_min {j ∈ D.C b | a ≤ j} ⟨hz.1, haz⟩
    rw [Function.iterate_succ_apply, he]
    exact hw j ((le_max_right _ _).trans_lt hj) hja

private theorem often [F.NeBot] [CountableInterFilter F] {I : Type} [Countable I]
    {P : I → X → Prop} (h : ∀ᶠ x in F, ∃ i, P i x) : ∃ i, ∃ᶠ x in F, P i x := by
  by_contra! hn
  obtain ⟨x, ⟨i, hi⟩, hg⟩ := (h.and (eventually_countable_forall.mpr hn)).exists
  exact hg i hi

private theorem retraction {I : Type} {S : Set I} (hs : S.Nonempty) :
    ∃ r : I → S, ∀ i : S, r i.val = i := by
  classical
  exact ⟨fun i ↦ if hi : i ∈ S then ⟨i, hi⟩ else ⟨_, hs.some_mem⟩,
    fun i ↦ dite_eq_left i.property⟩

variable [IsRegularCardinalOrder W]

include D in
private theorem split_many [F.NeBot] [CountableInterFilter F] (hw : ℵ₀ < #W)
    (e : X ≃ W) (hF : ∀ i : W, ∀ᶠ x in F, i ≤ e x) :
    ∃ T : Set W, #T = #X ∧ ∃ g : X → T, ∀ i : T, ∃ᶠ x in F, g x = i := by
  classical
  have hs (a : W) (ha : a ∈ D.S) : ∃ j < a, ∃ n : ℕ, ∃ᶠ x in F, (step D j)^[n] (e x) = a := by
    obtain ⟨l, hl, hc⟩ := D.ladders a ha
    have h (x : X) (hx : a ≤ e x) : ∃ p : ℕ × ℕ, (step D (l p.1))^[p.2] (e x) = a := by
      obtain ⟨n, i, hi, hn⟩ := walk D ha _ hx
      obtain ⟨k, hk⟩ := hc i hi
      exact ⟨(k, n), hn _ hk (hl k)⟩
    obtain ⟨⟨k,n⟩, hn⟩ := often ((hF a).mono h)
    exact ⟨l k, hl k, n, hn⟩
  have : Nonempty W := D.stat.nonempty.to_subtype.map Subtype.val
  choose! j hj n hn using hs
  have hcof : cof W ≠ ℵ₀ := by rw [cof_eq_cardinalMk]; exact hw.ne'
  obtain ⟨i, hi⟩ := exists_isStationary_preimage_singleton hcof D.stat hj
  let T (m : ℕ) := D.S ∩ j ⁻¹' {i} ∩ n ⁻¹' {m}
  have hT : IsStationary (⋃ m, T m) :=
    hi.mono fun a ha ↦ mem_iUnion.mpr ⟨n a, ha, rfl⟩
  obtain ⟨m, hm⟩ := (isStationary_iUnion_iff_of_countable hcof).mp hT
  obtain ⟨r, hr⟩ := retraction hm.nonempty
  refine ⟨T m, (mk_congr (enum (T m) hm.isCofinal).toEquiv.symm).trans
    (mk_congr e.symm), fun x ↦ r ((step D i)^[m] (e x)), fun a ↦ ?_⟩
  obtain ⟨⟨ha, hi⟩, hm⟩ := a.property
  change j a.val = i at hi
  change n a.val = m at hm
  have hx := hn a.val ha
  rw [hi, hm] at hx
  exact hx.mono fun _ h ↦ (congrArg r h).trans (hr a)

/-- Countably complete uniform filters on a cardinal with an avoiding sequence
have the maximum possible number of uniform ultrafilter extensions. -/
public theorem count_of_avoiding [CountableInterFilter F] (hw : ℵ₀ < #W) (hr : (#W).IsRegular)
    (e : X ≃ W) (hF : ∀ A ∈ F, #A = #X) (hD : AvoidingSequence W) :
    #{u : Ultrafilter X | (∀ A ∈ u, #A = #X) ∧ ∀ A ∈ F, A ∈ u} =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #X) := by
  have he := mk_congr e
  have hu := hw.trans_eq he.symm
  have : Infinite X := aleph0_le_mk_iff.mp hu.le
  have : CountableInterFilter (largeFilter X) := large_count (he.symm ▸ hr) hu
  have : (F ⊓ largeFilter X).NeBot := isLarge hF
  have hc (s : Set X) (hs : #s < #X) : sᶜ ∈ F ⊓ largeFilter X := by
    refine mem_inf_of_right ?_
    change #((sᶜ)ᶜ : Set X) < #X
    rwa [compl_compl]
  have hf (i : W) : ∀ᶠ x in F ⊓ largeFilter X, i ≤ e x := by
    have h : #(e ⁻¹' Iio i) < #X := by
      rw [he]
      exact (mk_le_of_injective (f := fun a : e ⁻¹' Iio i ↦
        (⟨e a.val, a.property⟩ : Iio i)) (fun _ _ ha ↦
          Subtype.ext (e.injective (congrArg Subtype.val ha)))).trans_lt
             (mk_Iio_lt i ord_cardinalMk)
    exact (show ∀ᶠ x in F ⊓ largeFilter X, x ∉ e ⁻¹' Iio i from hc _ h).mono
      fun _ hx ↦ le_of_not_gt hx
  obtain ⟨T, ht, g, hg⟩ := split_many hD hw e hf
  refine le_antisymm ((mk_set_le _).trans_eq mk_ultrafilter_of_infinite) ?_
  rw [← many hc ht g hg]
  exact mk_le_mk_of_subset fun _ h ↦ ⟨h.1, fun _ ha ↦ h.2 _ (mem_inf_of_left ha)⟩

/-- The avoidance principle at all successor cardinals. -/
@[expose] public def AllAvoid : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → Nonempty (AvoidingSequence (succ κ).ord.ToType)

private theorem countable_filter (h : ∀ A : ℕ → Set X, (∀ n, A n ∈ F) → (⋂ n, A n) ∈ F) :
    CountableInterFilter F := by
  constructor
  intro S hc hs
  rcases S.eq_empty_or_nonempty with he | he
  · simp [he]
  obtain ⟨f, rfl⟩ := hc.exists_eq_range he
  rw [sInter_range]
  exact h f fun n ↦ hs _ (mem_range_self n)

/-- Reduction of the full statement to the avoidance principle at successors. -/
public theorem of_avoid (h : AllAvoid) :
    SourceVariants.HartVanMillFilterUltrafilterCountNoCountablyCompleteUltrafilter := by
  intro κ μ F hκ _ hμ _ hF hcnt
  let W := (succ #κ).ord.ToType
  have hc := isRegular_succ (aleph0_le_mk κ)
  have he : #W = succ #κ := mk_ord_toType _
  have ho : IsRegularCardinalOrder W := by
    constructor
    rw [show cof W = _ from (Ordinal.cof_toType _).trans hc.cof_ord]
    simp [W]
  obtain ⟨e⟩ := Cardinal.eq.mp (hμ.trans he.symm)
  have := countable_filter hcnt
  exact count_of_avoiding ((aleph0_le_mk κ).trans_lt ((lt_succ _).trans_eq he.symm))
    (he.symm ▸ hc) e hF (h _ (aleph0_le_mk κ)).some

/-! ### Closure under instructions -/

section Hull

variable {I : Type 1} [LinearOrder I]

/-- `A` is closed under the instructions before `s`. -/
private def Closed (ords out : I → Finset Ordinal.{0}) (s : I) (A : Set Ordinal.{0}) : Prop :=
  ∀ i < s, (ords i : Set Ordinal.{0}) ⊆ A → (out i : Set Ordinal.{0}) ⊆ A

/-- The closure of `X` under the instructions before `s`. -/
private def hull (ords out : I → Finset Ordinal.{0}) (s : I) (X : Set Ordinal.{0}) :
    Set Ordinal.{0} :=
  ⋂₀ {A | X ⊆ A ∧ Closed ords out s A}

variable {ords out : I → Finset Ordinal.{0}} {s t : I} {X Y A : Set Ordinal.{0}}

private theorem subset_hull : X ⊆ hull ords out s X := subset_sInter fun _ h ↦ h.1

private theorem hull_min (h : X ⊆ A) (hA : Closed ords out s A) : hull ords out s X ⊆ A :=
  sInter_subset_of_mem ⟨h, hA⟩

private theorem hull_closed : Closed ords out s (hull ords out s X) := fun i hi h ↦
  subset_sInter fun _ hA ↦ hA.2 i hi (h.trans (hull_min hA.1 hA.2))

private theorem Closed.mono (h : Closed ords out t A) (hst : s ≤ t) : Closed ords out s A :=
  fun i hi ↦ h i (hi.trans_le hst)

private theorem hull_mono (hst : s ≤ t) (h : X ⊆ Y) : hull ords out s X ⊆ hull ords out t Y :=
  hull_min (h.trans subset_hull) (hull_closed.mono hst)

private theorem hull_idem (hst : s ≤ t) (h : X ⊆ hull ords out t Y) :
    hull ords out s X ⊆ hull ords out t Y :=
  hull_min h (hull_closed.mono hst)

private theorem hull_iUnion {ι : Type*} [Nonempty ι] (S : ι → I) (Y : ι → Set Ordinal.{0})
    (hd : ∀ a b, ∃ c, S a ≤ S c ∧ S b ≤ S c ∧ Y a ⊆ Y c ∧ Y b ⊆ Y c)
    (hs : ∀ i < s, ∃ a, i < S a) (hX : X ⊆ ⋃ a, Y a) :
    hull ords out s X ⊆ ⋃ a, hull ords out (S a) (Y a) := by
  have hdir : Directed (· ⊆ ·) fun a ↦ hull ords out (S a) (Y a) := fun a b ↦ by
    obtain ⟨c, h1, h2, h3, h4⟩ := hd a b
    exact ⟨c, hull_mono h1 h3, hull_mono h2 h4⟩
  refine hull_min (hX.trans (iUnion_mono fun _ ↦ subset_hull)) fun i hi h ↦ ?_
  obtain ⟨a, ha⟩ := hdir.exists_mem_subset_of_finset_subset_biUnion h
  obtain ⟨b, hb⟩ := hs i hi
  obtain ⟨c, h1, h2, h3, h4⟩ := hd a b
  exact (hull_closed i (hb.trans_le h2) (ha.trans (hull_mono h1 h3))).trans
    (subset_iUnion (fun a ↦ hull ords out (S a) (Y a)) c)

/-- `π` collapses `A` onto the ordinals below `β`. -/
private def Collapses (π : Ordinal.{0} → Ordinal.{0}) (A : Set Ordinal.{0}) (β : Ordinal.{0}) :
    Prop :=
  StrictMonoOn π A ∧ π '' A = Iio β

private theorem exists_collapse (hA : BddAbove A) : ∃ π β, Collapses π A β := by
  obtain ⟨b, hb⟩ := hA
  let S := A ∪ Ioi b
  have hS : ¬ BddAbove S := fun h ↦ not_bddAbove_Ioi b (h.mono subset_union_right)
  let e := Ordinal.enumOrd S
  have he : StrictMono e := Ordinal.enumOrd_strictMono hS
  have hinv (x : Ordinal.{0}) (hx : x ∈ S) : e (Function.invFun e x) = x :=
    Function.invFun_eq (Ordinal.enumOrd_surjective hS hx)
  obtain ⟨o, ho⟩ := Ordinal.enumOrd_surjective hS (show succ b ∈ S from Or.inr (lt_succ b))
  have hex : ∃ o, b < e o := ⟨o, (lt_succ b).trans_eq ho.symm⟩
  let β := wellFounded_lt.min {o | b < e o} hex
  refine ⟨Function.invFun e, β, fun x hx y hy hxy ↦ ?_, Set.ext fun o ↦ ⟨?_, fun ho ↦ ?_⟩⟩
  · apply he.lt_iff_lt.mp
    rwa [hinv x (Or.inl hx), hinv y (Or.inl hy)]
  · rintro ⟨x, hx, rfl⟩
    apply he.lt_iff_lt.mp
    rw [hinv x (Or.inl hx)]
    exact (hb hx).trans_lt (wellFounded_lt.min_mem {o | b < e o} hex)
  · have h : ¬ b < e o := fun h ↦ wellFounded_lt.not_lt_min {o | b < e o} h ho
    exact ⟨e o, (Ordinal.enumOrd_mem hS o).resolve_right h,
      Function.leftInverse_invFun he.injective o⟩

variable {π : Ordinal.{0} → Ordinal.{0}} {α β : Ordinal.{0}}

private theorem Collapses.eq_self (h : Collapses π A β) (hα : Iio α ⊆ A) :
    ∀ ξ < α, π ξ = ξ := by
  intro ξ
  induction ξ using WellFoundedLT.induction with
  | ind ξ ih =>
    intro hξ
    refine le_antisymm (le_of_not_gt fun hlt ↦ ?_) (le_of_forall_lt fun ζ hζ ↦ ?_)
    · obtain ⟨a, ha, he⟩ := h.2.ge (hlt.trans (h.2.le (mem_image_of_mem π (hα hξ))))
      have hax : a < ξ := (h.1.lt_iff_lt ha (hα hξ)).mp (he.trans_lt hlt)
      exact hax.ne ((ih a hax (hax.trans hξ)).symm.trans he)
    · rw [← ih ζ hζ (hζ.trans hξ)]
      exact h.1 (hα (hζ.trans hξ)) (hα hξ) hζ

private theorem Collapses.lt_iff (h : Collapses π A β) (hα : Iio α ⊆ A) {ζ : Ordinal.{0}}
    (hζ : ζ ∈ A) : π ζ < α ↔ ζ < α := by
  refine ⟨fun hlt ↦ ?_, fun hlt ↦ (h.eq_self hα ζ hlt).trans_lt hlt⟩
  have := h.eq_self hα _ hlt
  exact (h.1.injOn (hα hlt) hζ this) ▸ hlt

private theorem Collapses.succ (h : Collapses π A β) {ν : Ordinal.{0}} (h1 : ν ∈ A)
    (h2 : ν + 1 ∈ A) : π (ν + 1) = π ν + 1 := by
  have hlt := h.1 h1 h2 (lt_add_one ν)
  refine le_antisymm ?_ (add_one_le_of_lt hlt)
  obtain ⟨a, ha, he⟩ := h.2.ge ((add_one_le_of_lt hlt).trans_lt (h.2.le (mem_image_of_mem π h2)))
  rw [← he]
  refine (h.1.le_iff_le h2 ha).mpr (add_one_le_of_lt ((h.1.lt_iff_lt h1 ha).mp ?_))
  rw [he]
  exact lt_add_one _

/-- Transport of closures along a collapse which preserves the relevant instructions. -/
private theorem hull_collapse {map : (Ordinal.{0} → Ordinal.{0}) → I → I}
    (ords_map : ∀ i, (ords i : Set Ordinal.{0}) ⊆ A → ords (map π i) = (ords i).image π)
    (map_surj : ∀ j, (ords j : Set Ordinal.{0}) ⊆ π '' A →
      ∃ i, (ords i : Set Ordinal.{0}) ⊆ A ∧ map π i = j)
    (hc : Collapses π A β) (hA : Closed ords out s A)
    (cond : ∀ i < s, (ords i : Set Ordinal.{0}) ⊆ A → out (map π i) = (out i).image π)
    (h1 : ∀ j, (ords j : Set Ordinal.{0}) ⊆ A → (map π j < t ↔ j < s)) (hY : Y ⊆ A) :
    hull ords out t (π '' Y) = π '' hull ords out s Y := by
  have hYA := hull_min hY hA
  apply Subset.antisymm
  · refine hull_min (image_mono subset_hull) fun j hj h ↦ ?_
    obtain ⟨i, hi, rfl⟩ := map_surj j (h.trans (image_mono hYA))
    have his := (h1 i hi).mp hj
    rw [ords_map i hi, Finset.coe_image, hc.1.injOn.image_subset_image_iff hi hYA] at h
    rw [cond i his hi, Finset.coe_image]
    exact image_mono (hull_closed i his h)
  · rintro _ ⟨x, hx, rfl⟩
    have : hull ords out s Y ⊆ {x | x ∈ A ∧ π x ∈ hull ords out t (π '' Y)} := by
      refine hull_min (fun y hy ↦ ⟨hY hy, subset_hull (mem_image_of_mem π hy)⟩) fun i hi h ↦ ?_
      have ha : (ords i : Set Ordinal.{0}) ⊆ A := fun x hx ↦ (h hx).1
      have hsub := hull_closed (ords := ords) (out := out) (X := π '' Y) (map π i)
        ((h1 i ha).mpr hi)
      rw [cond i hi ha, ords_map i ha, Finset.coe_image, Finset.coe_image] at hsub
      have hsub := hsub (image_subset_iff.mpr fun x hx ↦ (h hx).2)
      exact fun x hx ↦ ⟨hA i hi ha hx, hsub (mem_image_of_mem π hx)⟩
    exact (this hx).2

end Hull

/-! ### Machines -/

/-- A machine: a well-ordered class of instructions, each reading and returning finitely many
ordinals, with a condensation property. -/
private structure Machine (I : Type 1) [LinearOrder I] where
  /-- The level. -/
  lvl : I → Ordinal.{0}
  /-- Ordinals which are read. -/
  ords : I → Finset Ordinal.{0}
  /-- Ordinals which are returned. -/
  out : I → Finset Ordinal.{0}
  /-- Replacement of the ordinals which occur. -/
  map : (Ordinal.{0} → Ordinal.{0}) → I → I
  /-- The first instruction of a level. -/
  bot : Ordinal.{0} → I
  lvl_mem : ∀ i, lvl i ∈ ords i
  ords_le : ∀ i, ∀ ξ ∈ ords i, ξ ≤ lvl i
  lvl_mono : Monotone lvl
  ords_bot : ∀ ν, ords (bot ν) = {ν}
  bot_le : ∀ i, bot (lvl i) ≤ i
  bot_mono : StrictMono bot
  out_bot : ∀ ν, out (bot ν) = {ν + 1}
  ords_map : ∀ π A, StrictMonoOn π A → ∀ i, (ords i : Set Ordinal.{0}) ⊆ A →
    ords (map π i) = (ords i).image π
  map_lt : ∀ π A, StrictMonoOn π A → ∀ i j, (ords i : Set Ordinal.{0}) ⊆ A →
    (ords j : Set Ordinal.{0}) ⊆ A → i < j → map π i < map π j
  map_surj : ∀ π A, StrictMonoOn π A → ∀ j, (ords j : Set Ordinal.{0}) ⊆ π '' A →
      ∃ i, (ords i : Set Ordinal.{0}) ⊆ A ∧ map π i = j
  cond : ∀ π A β, Collapses π A β → ∀ s, Closed ords out s A → ∀ i < s,
    (ords i : Set Ordinal.{0}) ⊆ A → out (map π i) = (out i).image π
  bound : ∀ ν, ∀ a ≤ ν, ∀ b ≤ ν, ∀ F : Finset Ordinal.{0}, (∀ ξ ∈ F, ξ ≤ ν) →
    ∃ i, lvl i = ν ∧ (ords i : Set Ordinal.{0}) ⊆ {ν, a, b} ∪ (F : Set Ordinal.{0}) ∧
      ∃ η, out i = {η} ∧ (∀ ξ ∈ hull ords out (bot ν) (Iio a ∪ F), ξ < b → ξ < η) ∧
        ∀ ζ, (∀ ξ ∈ hull ords out (bot ν) (Iio a ∪ F), ξ < b → ξ < ζ) → η ≤ ζ
  countable : ∀ F : Finset Ordinal.{0}, {i | ords i ⊆ F}.Countable
  decode : ∀ (ρ : Ordinal.{0} → Ordinal.{0}) (κ : Ordinal.{0}), ∃ (s : I) (p : Finset Ordinal.{0}),
    ∀ A, Closed ords out s A → (p : Set Ordinal.{0}) ⊆ A → ∀ ξ < κ, ξ ∈ A → ρ ξ ∈ A

namespace Machine

variable {I : Type 1} [LinearOrder I] (M : Machine I)
  {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}} {α β γ δ : Ordinal.{0}} {s t : I}

/-- The closure of `X` under the instructions before `s`. -/
private abbrev H (s : I) (X : Set Ordinal.{0}) : Set Ordinal.{0} := hull M.ords M.out s X

private theorem lvl_bot (ν : Ordinal.{0}) : M.lvl (M.bot ν) = ν := by
  simpa [M.ords_bot] using M.lvl_mem (M.bot ν)

private theorem lt_bot {i : I} {ν : Ordinal.{0}} : i < M.bot ν ↔ M.lvl i < ν := by
  refine ⟨fun h ↦ lt_of_not_ge fun hn ↦ ?_, fun h ↦ lt_of_not_ge fun hn ↦ ?_⟩
  · exact ((M.bot_mono.monotone hn).trans (M.bot_le i)).not_gt h
  · exact ((M.lvl_bot ν).ge.trans (M.lvl_mono hn)).not_gt h

private theorem lvl_map (hπ : StrictMonoOn π A) {i : I} (hi : (M.ords i : Set Ordinal.{0}) ⊆ A) :
    M.lvl (M.map π i) = π (M.lvl i) := by
  apply le_antisymm
  · have h := M.lvl_mem (M.map π i)
    rw [M.ords_map π A hπ i hi, Finset.mem_image] at h
    obtain ⟨ξ, hξ, he⟩ := h
    rw [← he]
    exact (hπ.le_iff_le (hi hξ) (hi (M.lvl_mem i))).mpr (M.ords_le i ξ hξ)
  · apply M.ords_le
    rw [M.ords_map π A hπ i hi]
    exact Finset.mem_image_of_mem _ (M.lvl_mem i)

private theorem map_lt_iff (hπ : StrictMonoOn π A) {i j : I}
    (hi : (M.ords i : Set Ordinal.{0}) ⊆ A) (hj : (M.ords j : Set Ordinal.{0}) ⊆ A) :
    M.map π i < M.map π j ↔ i < j := by
  refine ⟨fun h ↦ ?_, M.map_lt π A hπ i j hi hj⟩
  rcases lt_trichotomy i j with h' | rfl | h'
  · exact h'
  · exact (lt_irrefl _ h).elim
  · exact (h.asymm (M.map_lt π A hπ j i hj hi h')).elim

/-- `t` cuts the collapsed instructions as `s` cuts the instructions in `A`. -/
private def Cuts (π : Ordinal.{0} → Ordinal.{0}) (A : Set Ordinal.{0}) (β : Ordinal.{0})
    (s t : I) : Prop :=
  (∀ j, (M.ords j : Set Ordinal.{0}) ⊆ A → (M.map π j < t ↔ j < s)) ∧
    ∀ j < t, (M.ords j : Set Ordinal.{0}) ⊆ Iio β

private theorem exists_cuts [WellFoundedLT I] (hc : Collapses π A β) (s : I) :
    ∃ t, M.Cuts π A β s t := by
  by_cases h : ∃ i, (M.ords i : Set Ordinal.{0}) ⊆ A ∧ s ≤ i
  · let P := {i | (M.ords i : Set Ordinal.{0}) ⊆ A ∧ s ≤ i}
    let i := wellFounded_lt.min P h
    have hi : i ∈ P := wellFounded_lt.min_mem P h
    refine ⟨M.map π i, fun j hj ↦ (M.map_lt_iff hc.1 hj hi.1).trans
      ⟨fun hlt ↦ lt_of_not_ge fun hs ↦ wellFounded_lt.not_lt_min P ⟨hj, hs⟩ hlt,
        fun hlt ↦ hlt.trans_le hi.2⟩, fun j hj ξ hξ ↦ ?_⟩
    refine ((M.ords_le j ξ hξ).trans (M.lvl_mono hj.le)).trans_lt ?_
    rw [M.lvl_map hc.1 hi.1]
    exact hc.2.le (mem_image_of_mem π (hi.1 (M.lvl_mem i)))
  · push Not at h
    refine ⟨M.bot β, fun j hj ↦ iff_of_true (M.lt_bot.mpr ?_) (h j hj), fun j hj ξ hξ ↦
      (M.ords_le j ξ hξ).trans_lt (M.lt_bot.mp hj)⟩
    rw [M.lvl_map hc.1 hj]
    exact hc.2.le (mem_image_of_mem π (hj (M.lvl_mem j)))

private theorem H_collapse (hc : Collapses π A β) (hA : Closed M.ords M.out s A)
    (h1 : ∀ j, (M.ords j : Set Ordinal.{0}) ⊆ A → (M.map π j < t ↔ j < s))
    {Y : Set Ordinal.{0}} (hY : Y ⊆ A) : M.H t (π '' Y) = π '' M.H s Y :=
  hull_collapse (M.ords_map π A hc.1) (M.map_surj π A hc.1) hc hA (M.cond π A β hc s hA) h1 hY

/-- The closure of an ordinal below `α` and finitely many ordinals can be cofinal in `α`. -/
private def Sing (s : I) (α : Ordinal.{0}) : Prop :=
  ∃ γ < α, ∃ p : Finset Ordinal.{0}, ∀ ξ < α, ∃ ζ ∈ M.H s (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < α

/-- No instruction before `s` has this property with parameters in `A`. -/
private def Reg (A : Set Ordinal.{0}) (s : I) (α : Ordinal.{0}) : Prop :=
  ∀ i < s, ∀ γ < α, ∀ p : Finset Ordinal.{0}, (p : Set Ordinal.{0}) ⊆ A →
    ∃ ξ < α, ∀ ζ ∈ M.H i (Iio γ ∪ p), ζ < α → ζ < ξ

/-- `s` is the least instruction whose closures are cofinal in `α`. -/
private def Least (s : I) (α : Ordinal.{0}) : Prop := M.Sing s α ∧ ∀ j < s, ¬ M.Sing j α

private theorem image_Iio_union (hc : Collapses π A β) (hα : Iio α ⊆ A) (hγ : γ ≤ α)
    (p : Set Ordinal.{0}) : π '' (Iio γ ∪ p) = Iio γ ∪ π '' p := by
  rw [image_union]
  congr 1
  refine (image_congr fun ξ hξ ↦ hc.eq_self hα ξ (lt_of_lt_of_le hξ hγ)).trans (image_id _)

private theorem least_of_cuts (hA : Closed M.ords M.out s A) (hc : Collapses π A β)
    (ht : M.Cuts π A β s t) (hα : Iio α ⊆ A) (hr : M.Reg A s α)
    (hγ : γ < α) {p : Finset Ordinal.{0}} (hp : (p : Set Ordinal.{0}) ⊆ A)
    (hs : ∀ ξ < α, ∃ ζ ∈ M.H s (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < α) : M.Least t α := by
  classical
  constructor
  · refine ⟨γ, hγ, p.image π, fun ξ hξ ↦ ?_⟩
    obtain ⟨ζ, hζ, h1, h2⟩ := hs ξ hξ
    refine ⟨ζ, ?_, h1, h2⟩
    rw [Finset.coe_image, ← image_Iio_union hc hα hγ.le,
      M.H_collapse hc hA ht.1 (union_subset ((Iio_subset_Iio hγ.le).trans hα) hp)]
    exact ⟨ζ, hζ, hc.eq_self hα ζ h2⟩
  · rintro j hj ⟨γ', hγ', p', h⟩
    have hβ : Iio α ⊆ Iio β := fun ξ hξ ↦ by
      rw [← hc.2]
      exact ⟨ξ, hα hξ, hc.eq_self hα ξ hξ⟩
    obtain ⟨i, hi, rfl⟩ := M.map_surj π A hc.1 j ((ht.2 j hj).trans hc.2.ge)
    have his := (ht.1 i hi).mp hj
    -- parameters above the image do not matter
    let q := (p'.filter (· < β)).image (Function.invFunOn π A)
    have hinv (x : Ordinal.{0}) (hx : x < β) :
        Function.invFunOn π A x ∈ A ∧ π (Function.invFunOn π A x) = x :=
      have h : ∃ a ∈ A, π a = x := hc.2.ge hx
      ⟨Function.invFunOn_mem h, Function.invFunOn_eq h⟩
    have hq : (q : Set Ordinal.{0}) ⊆ A := fun x hx ↦ by
      obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hx
      exact (hinv y (Finset.mem_filter.mp hy).2).1
    have hY : Iio γ' ∪ (q : Set Ordinal.{0}) ⊆ A :=
      union_subset ((Iio_subset_Iio hγ'.le).trans hα) hq
    have hsub : M.H (M.map π i) (Iio γ' ∪ p') ⊆ π '' M.H i (Iio γ' ∪ q) ∪ Ici β := by
      have he := M.H_collapse (t := M.map π i) (s := i) hc (hA.mono his.le)
        (fun j hj ↦ M.map_lt_iff hc.1 hj hi) hY
      refine hull_min (union_subset (fun x hx ↦ Or.inl ?_) fun x hx ↦ ?_) fun k hk h ↦ ?_
      · rw [← he, image_Iio_union hc hα hγ'.le]
        exact subset_hull (Or.inl hx)
      · rcases lt_or_ge x β with hb | hb
        · refine Or.inl ⟨_, subset_hull (Or.inr (Finset.mem_image_of_mem _
            (Finset.mem_filter.mpr ⟨hx, hb⟩))), (hinv x hb).2⟩
        · exact Or.inr hb
      · refine Subset.trans ?_ subset_union_left
        rw [← he] at h ⊢
        exact hull_closed k hk fun x hx ↦
          (h hx).resolve_right (notMem_Ici.mpr (ht.2 k (hk.trans hj) hx))
    obtain ⟨ξ, hξ, hb⟩ := hr i his γ' hγ' q hq
    obtain ⟨ζ, hζ, h1, h2⟩ := h ξ hξ
    rcases hsub hζ with ⟨x, hx, rfl⟩ | h3
    · have hxA := hull_min hY (hA.mono his.le) hx
      have hxα := (hc.lt_iff hα hxA).mp h2
      rw [hc.eq_self hα x hxα] at h1
      exact (hb x hx hxα).not_ge h1
    · exact (show β ≤ ζ from h3).not_gt (hβ h2)

end Machine

/-! ### Approximations below a point -/

namespace Machine

variable {I : Type 1} [LinearOrder I] [WellFoundedLT I] (M : Machine I)
  {A : Set Ordinal.{0}} {α γ δ : Ordinal.{0}} {r s : I} {p : Finset Ordinal.{0}}

omit [WellFoundedLT I] in
private theorem mk_hull_le {c : Cardinal.{1}} (hc : ℵ₀ ≤ c) (hA : #A ≤ c) (s : I) :
    #(M.H s A) ≤ c := by
  let step (B : Set Ordinal.{0}) : Set Ordinal.{0} :=
    B ∪ ⋃ F : Finset B, ⋃ i : {i | M.ords i ⊆ F.map (Function.Embedding.subtype _)},
      (M.out i : Set Ordinal.{0})
  have hstep (B : Set Ordinal.{0}) (hB : #B ≤ c) : #(step B) ≤ c := by
    refine (mk_union_le _ _).trans (add_le_of_le hc hB ?_)
    have hF : #(Finset B) ≤ c := by
      rcases finite_or_infinite B with h | h
      · exact (mk_le_aleph0 (α := Finset B)).trans hc
      · exact (mk_finset_of_infinite B).trans_le hB
    refine (mk_iUnion_le _).trans ((mul_le_mul' hF (ciSup_le' fun F ↦ ?_)).trans_eq
      (mul_eq_self hc))
    have : Countable {i | M.ords i ⊆ F.map (Function.Embedding.subtype _)} :=
      (M.countable _).to_subtype
    have : (⋃ i : {i | M.ords i ⊆ F.map (Function.Embedding.subtype _)},
      (M.out i : Set Ordinal.{0})).Countable := countable_iUnion fun i ↦ (M.out i).countable_toSet
    exact this.le_aleph0.trans hc
  let B (n : ℕ) : Set Ordinal.{0} := step^[n] A
  have hB (n : ℕ) : #(B n) ≤ c := by
    induction n with
    | zero => exact hA
    | succ n ih =>
      change #(step^[n + 1] A) ≤ c
      rw [Function.iterate_succ_apply']
      exact hstep _ ih
  have hsucc (n : ℕ) : B (n + 1) = step (B n) := Function.iterate_succ_apply' step n A
  have hmono : Monotone B := monotone_nat_of_le_succ fun n ↦ by
    rw [hsucc]
    exact subset_union_left
  have hsub : M.H s A ⊆ ⋃ n, B n := by
    refine hull_min (subset_iUnion B 0) fun i _ hi ↦ ?_
    obtain ⟨n, hn⟩ := (hmono.directed_le).exists_mem_subset_of_finset_subset_biUnion hi
    refine Subset.trans ?_ (subset_iUnion B (n + 1))
    rw [hsucc]
    classical
    let F : Finset (B n) := (M.ords i).subtype (· ∈ B n)
    have hF : M.ords i ⊆ F.map (Function.Embedding.subtype _) := fun x hx ↦ by
      rw [Finset.mem_map]
      exact ⟨⟨x, hn hx⟩, Finset.mem_subtype.mpr hx, rfl⟩
    exact fun x hx ↦ Or.inr (mem_iUnion.mpr ⟨F, mem_iUnion.mpr ⟨⟨i, hF⟩, hx⟩⟩)
  refine (mk_le_mk_of_subset hsub).trans ?_
  have h := mk_iUnion_le_lift.{1, 0} B
  rw [mk_nat, lift_aleph0, lift_id'.{0, 1}] at h
  exact h.trans ((mul_le_mul' hc (ciSup_le' fun n ↦ by simpa using hB n)).trans_eq (mul_eq_self hc))

omit [WellFoundedLT I] in
private theorem hull_bdd (hA : BddAbove A) (s : I) : BddAbove (M.H s A) := by
  have := Ordinal.bddAbove_iff_small.mp hA
  let c : Cardinal.{0} := max ℵ₀ #(Shrink.{0} A)
  have hc : ℵ₀ ≤ lift.{1} c := aleph0_le_lift.mpr (le_max_left _ _)
  have hAc : #A ≤ lift.{1} c := by
    have h := lift_mk_shrink'.{1, 0} A
    rw [lift_id'.{0, 1}] at h
    rw [← h]
    exact lift_le.mpr (le_max_right _ _)
  have h := M.mk_hull_le hc hAc s
  refine Ordinal.bddAbove_iff_small.mpr ((small_iff_lift_mk_lt_univ).mpr ?_)
  rw [lift_id'.{1, 1}]
  exact h.trans_lt (lift_lt_univ c)

/-- The point `α` below `δ` is closed at the instruction `r`, and singular there with the
given parameters. -/
private structure Approx (δ γ : Ordinal.{0}) (p : Finset Ordinal.{0}) (α : Ordinal.{0}) (r : I) :
    Prop where
  above : γ < α
  below : α < δ
  closed : ∀ ζ ∈ M.H r (Iio α ∪ p), ζ < δ → ζ < α
  cofinal : ∀ ξ < α, ∃ ζ ∈ M.H r (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < α

omit [WellFoundedLT I] in
private theorem Approx.lt {M : Machine I} {α' : Ordinal.{0}} {r' : I} (h : M.Approx δ γ p α r)
    (h' : M.Approx δ γ p α' r') (hα : α < α') : r < r' := by
  refine lt_of_not_ge fun hn ↦ ?_
  obtain ⟨ζ, hζ, h1, h2⟩ := h'.cofinal α hα
  exact (h.closed ζ (hull_mono hn (union_subset_union_left _ (Iio_subset_Iio h.above.le)) hζ)
    (h2.trans h'.below)).not_ge h1

omit [WellFoundedLT I] in
/-- Limits of approximations, at an instruction which is the limit of the given ones. -/
private theorem approx_limit {ι : Type*} [Nonempty ι] (a : ι → Ordinal.{0}) (r : ι → I) {t : I}
    (hak : ∀ k, a k < α) (hd : ∀ k l, ∃ m, r k < r m ∧ r l < r m ∧ a k ≤ a m ∧ a l ≤ a m)
    (ht : ∀ k, r k < t) (hlt : ∀ i < t, ∃ k, i < r k) (hcof : ∀ ξ < α, ∃ k, ξ < a k)
    (hbd : ∀ k, ∃ l, ∀ ζ ∈ M.H (r k) (Iio (a k) ∪ p), ζ < δ → ζ < a l)
    (hbig : ∀ ξ < α, ∃ k, ∃ ζ ∈ M.H (r k) (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ)
    (hαδ : α < δ) (hγ : γ < α) :
    M.Approx δ γ p α t ∧ M.Reg (M.H t (Iio α ∪ p)) t α := by
  have hun : M.H t (Iio α ∪ p) ⊆ ⋃ k, M.H (r k) (Iio (a k) ∪ p) := by
    refine hull_iUnion r (fun k ↦ Iio (a k) ∪ p) (fun k l ↦ ?_) hlt ?_
    · obtain ⟨m, h1, h2, h3, h4⟩ := hd k l
      exact ⟨m, h1.le, h2.le, union_subset_union_left _ (Iio_subset_Iio h3),
        union_subset_union_left _ (Iio_subset_Iio h4)⟩
    · rintro x (hx | hx)
      · obtain ⟨k, hk⟩ := hcof x hx
        exact mem_iUnion.mpr ⟨k, Or.inl hk⟩
      · exact mem_iUnion.mpr ⟨Classical.arbitrary ι, Or.inr hx⟩
  have hcl (ζ : Ordinal.{0}) (hζ : ζ ∈ M.H t (Iio α ∪ p)) (h : ζ < δ) : ζ < α := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hun hζ)
    obtain ⟨l, hl⟩ := hbd k
    exact (hl ζ hk h).trans (hak l)
  have hγs : Iio γ ∪ (p : Set Ordinal.{0}) ⊆ Iio α ∪ p :=
    union_subset_union_left _ (Iio_subset_Iio hγ.le)
  refine ⟨⟨hγ, hαδ, hcl, fun ξ hξ ↦ ?_⟩, fun i hi γ' hγ' q hq ↦ ?_⟩
  · obtain ⟨k, ζ, hζ, h1, h2⟩ := hbig ξ hξ
    have h3 := hull_mono (ht k).le Subset.rfl hζ
    exact ⟨ζ, h3, h1, hcl ζ (hull_mono le_rfl hγs h3) h2⟩
  · have hdir : Directed (· ⊆ ·) fun k ↦ M.H (r k) (Iio (a k) ∪ p) := fun k l ↦ by
      obtain ⟨m, h1, h2, h3, h4⟩ := hd k l
      exact ⟨m, hull_mono h1.le (union_subset_union_left _ (Iio_subset_Iio h3)),
        hull_mono h2.le (union_subset_union_left _ (Iio_subset_Iio h4))⟩
    obtain ⟨k, hk⟩ := hdir.exists_mem_subset_of_finset_subset_biUnion (hq.trans hun)
    obtain ⟨l, hl⟩ := hlt i hi
    obtain ⟨n, hn⟩ := hcof γ' hγ'
    obtain ⟨m, h1, h2, h3, -⟩ := hd k l
    obtain ⟨m', h4, h5, h6, h7⟩ := hd m n
    obtain ⟨l', hl'⟩ := hbd m'
    refine ⟨a l', hak l', fun ζ hζ hζα ↦ hl' ζ (hull_idem (hl.trans (h2.trans h4)).le ?_ hζ)
      (hζα.trans hαδ)⟩
    refine union_subset (fun x hx ↦ subset_hull (Or.inl ?_)) (hk.trans (hull_mono (h1.trans h4).le
      (union_subset_union_left _ (Iio_subset_Iio (h3.trans h6)))))
    exact (show x < γ' from hx).trans (hn.trans_le h7)

/-- Limits of approximations before an instruction. -/
private theorem exists_limit {ι : Type*} [Nonempty ι] (a : ι → Ordinal.{0}) (r : ι → I)
    (hrs : ∀ k, r k < s) (hak : ∀ k, a k < α)
    (hd : ∀ k l, ∃ m, r k < r m ∧ r l < r m ∧ a k ≤ a m ∧ a l ≤ a m)
    (hcof : ∀ ξ < α, ∃ k, ξ < a k)
    (hbd : ∀ k, ∃ l, ∀ ζ ∈ M.H (r k) (Iio (a k) ∪ p), ζ < δ → ζ < a l)
    (hbig : ∀ ξ < α, ∃ k, ∃ ζ ∈ M.H (r k) (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ)
    (hαδ : α < δ) (hγ : γ < α) :
    ∃ t, (∀ k, r k < t) ∧ (∀ i < t, ∃ k, i < r k) ∧ M.Approx δ γ p α t ∧
      M.Reg (M.H t (Iio α ∪ p)) t α := by
  let P := {x | ∀ k, r k < x}
  have hP : P.Nonempty := ⟨s, hrs⟩
  let t := wellFounded_lt.min P hP
  have ht : t ∈ P := wellFounded_lt.min_mem P hP
  have hlt (i : I) (hi : i < t) : ∃ k, i < r k := by
    have : i ∉ P := fun h ↦ wellFounded_lt.not_lt_min P h hi
    obtain ⟨k, hk⟩ := not_forall.mp this
    obtain ⟨m, hm, -⟩ := hd k k
    exact ⟨m, (le_of_not_gt hk).trans_lt hm⟩
  exact ⟨t, ht, hlt, M.approx_limit a r hak hd ht hlt hcof hbd hbig hαδ hγ⟩

/-- The points whose least instruction is the first one of a level `μ + ω`. -/
private def Spec (α : Ordinal.{0}) : Prop := ∃ μ, M.Least (M.bot (μ + Ordinal.omega0)) α

omit [WellFoundedLT I] in
private theorem Least.unique {M : Machine I} {s t : I} (hs : M.Least s α) (ht : M.Least t α) :
    s = t :=
  le_antisymm (le_of_not_gt fun h ↦ hs.2 t h ht.1) (le_of_not_gt fun h ↦ ht.2 s h hs.1)

private theorem lt_add_omega {ξ μ : Ordinal.{0}} :
    ξ < μ + Ordinal.omega0 ↔ ∃ n : ℕ, ξ < μ + n := by
  refine ⟨fun h ↦ ?_, fun ⟨n, hn⟩ ↦ hn.trans (by simp)⟩
  rcases lt_or_ge ξ μ with h' | h'
  · exact ⟨0, by simpa using h'⟩
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.mp ((Ordinal.sub_lt_of_le h').mpr h)
  refine ⟨n + 1, ?_⟩
  rw [← Ordinal.add_sub_cancel_of_le h', hn]
  gcongr
  exact_mod_cast Nat.lt_succ_self n

/-- At a limit of approximations in the special set, the limiting instruction is itself first at a
level `μ + ω`. -/
private theorem spec_limit {ι : Type*} (a : ι → Ordinal.{0}) (r' : ι → I) {t : I}
    (hr' : ∀ i < t, ∃ k, i < r' k) (hrt : ∀ k, r' k < t) (hak : ∀ k, a k < α)
    (hap : ∀ k, M.Approx δ γ p (a k) (r' k))
    (h : M.Approx δ γ p α t) (hr : M.Reg (M.H t (Iio α ∪ p)) t α) (hS : M.Spec α) :
    ∃ μ, t = M.bot (μ + Ordinal.omega0) := by
  let A := M.H t (Iio α ∪ p)
  have hAt : Closed M.ords M.out t A := hull_closed
  have hαA : Iio α ⊆ A := subset_union_left.trans subset_hull
  have hpA : (p : Set Ordinal.{0}) ⊆ A := subset_union_right.trans subset_hull
  obtain ⟨π, β, hc⟩ := exists_collapse (A := A) (M.hull_bdd
    (bddAbove_Iio.union p.bddAbove) t)
  obtain ⟨t', ht'⟩ := M.exists_cuts hc t
  obtain ⟨μ', hμ'⟩ := hS
  have hl := M.least_of_cuts hAt hc ht' hαA hr h.above hpA h.cofinal
  obtain rfl := hl.unique hμ'
  have hex (n : ℕ) : ∃ m ∈ A, π m = μ' + n := by
    have := ht'.2 (M.bot (μ' + n)) (M.bot_mono (by simp))
    rw [M.ords_bot, Finset.coe_singleton, singleton_subset_iff, ← hc.2] at this
    exact this
  have hbot (m : Ordinal.{0}) (hm : m ∈ A) : (M.ords (M.bot m) : Set Ordinal.{0}) ⊆ A := by
    rwa [M.ords_bot, Finset.coe_singleton, singleton_subset_iff]
  have hlt (j : I) (hj : (M.ords j : Set Ordinal.{0}) ⊆ A) :
      j < t ↔ π (M.lvl j) < μ' + Ordinal.omega0 := by
    rw [← ht'.1 j hj, M.lt_bot, M.lvl_map hc.1 hj]
  obtain ⟨μ, hμ, hμe⟩ := hex 0
  rw [Nat.cast_zero, add_zero] at hμe
  have hn (n : ℕ) : μ + n ∈ A ∧ π (μ + n) = μ' + n := by
    induction n with
    | zero => simpa using ⟨hμ, hμe⟩
    | succ n ih =>
      have h1 := hAt (M.bot (μ + n)) ((hlt _ (hbot _ ih.1)).mpr (by
        rw [M.lvl_bot, ih.2]; simp)) (hbot _ ih.1)
      rw [M.out_bot, Finset.coe_singleton, singleton_subset_iff] at h1
      rw [Nat.cast_succ, ← add_assoc, ← add_assoc]
      exact ⟨h1, (hc.succ ih.1 h1).trans (congrArg (· + 1) ih.2)⟩
  have hiff (j : I) (hj : (M.ords j : Set Ordinal.{0}) ⊆ A) (hjt : j < t) :
      j < M.bot (μ + Ordinal.omega0) := by
    obtain ⟨n, h⟩ := lt_add_omega.mp ((hlt j hj).mp hjt)
    rw [← (hn n).2] at h
    exact M.lt_bot.mpr (lt_add_omega.mpr ⟨n, (hc.1.lt_iff_lt (hj (M.lvl_mem j)) (hn n).1).mp h⟩)
  refine ⟨μ, le_antisymm (le_of_not_gt fun hbt ↦ ?_) (le_of_not_gt fun htb ↦ ?_)⟩
  · obtain ⟨k, hk⟩ := hr' _ hbt
    have hsub : M.H t (Iio γ ∪ p) ⊆ M.H (r' k) (Iio γ ∪ p) := by
      have hBA : M.H (r' k) (Iio γ ∪ p) ⊆ A :=
        hull_mono (hrt k).le (union_subset_union_left _ (Iio_subset_Iio h.above.le))
      exact hull_min subset_hull fun j hj hjB ↦
        hull_closed j ((hiff j (hjB.trans hBA) hj).trans hk) hjB
    obtain ⟨ζ, hζ, h1, h2⟩ := h.cofinal (a k) (hak k)
    exact ((hap k).closed ζ (hull_mono le_rfl (union_subset_union_left _
      (Iio_subset_Iio (hap k).above.le)) (hsub hζ)) (h2.trans h.below)).not_ge h1
  · obtain ⟨n, hn'⟩ := lt_add_omega.mp (M.lt_bot.mp htb)
    have h1 := (hlt (M.bot (μ + n)) (hbot _ (hn n).1)).mpr (by
      rw [M.lvl_bot, (hn n).2]; simp)
    exact ((M.lvl_mono h1.le).trans_lt hn').ne (M.lvl_bot _)

end Machine

/-! ### Nonreflection -/

namespace Machine

variable {I : Type 1} [LinearOrder I] [WellFoundedLT I] (M : Machine I)
  {α γ δ : Ordinal.{0}} {r s : I} {p : Finset Ordinal.{0}}

omit [WellFoundedLT I] in
/-- Instructions with an immediate predecessor are never least. -/
private theorem next (hs : M.Least s δ) (hlim : ∀ ξ < δ, ξ + 1 < δ) (hγ : γ < δ)
    (hcof : ∀ ξ < δ, ∃ ζ ∈ M.H s (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ) :
    (∃ i, i < s) ∧ ∀ i < s, ∀ ξ < δ, ∃ j < s, i < j ∧
      ∃ ζ ∈ M.H j (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ := by
  classical
  have hne : ∃ i, i < s := by
    by_contra! hn
    have h0 : (insert γ (p.filter (· < δ))).Nonempty := ⟨γ, Finset.mem_insert_self _ _⟩
    have hm := (insert γ (p.filter (· < δ))).max'_mem h0
    have hmδ : (insert γ (p.filter (· < δ))).max' h0 < δ := by
      rcases Finset.mem_insert.mp hm with h | h
      · exact h.trans_lt hγ
      · exact (Finset.mem_filter.mp h).2
    obtain ⟨ζ, hζ, h1, h2⟩ := hcof _ (hlim _ hmδ)
    have hζ' : ζ ∈ Iio γ ∪ (p : Set Ordinal.{0}) :=
      hull_min Subset.rfl (fun i hi ↦ ((hn i).not_gt hi).elim) hζ
    have : ζ ≤ (insert γ (p.filter (· < δ))).max' h0 := by
      rcases hζ' with h | h
      · exact (show ζ < γ from h).le.trans (Finset.le_max' _ _ (Finset.mem_insert_self _ _))
      · have hm' : ζ ∈ insert γ (p.filter (· < δ)) := by
          rw [Finset.mem_insert, Finset.mem_filter]
          exact Or.inr ⟨h, h2⟩
        exact Finset.le_max' _ _ hm'
    exact ((lt_add_one _).trans_le h1).not_ge this
  have hmax (i : I) (hi : i < s) : ∃ j < s, i < j := by
    by_contra! hn
    refine hs.2 i hi ⟨γ, hγ, p ∪ M.out i, fun ξ hξ ↦ ?_⟩
    obtain ⟨ζ, hζ, h⟩ := hcof ξ hξ
    refine ⟨ζ, hull_min ?_ (fun j hj hX ↦ ?_) hζ, h⟩
    · rw [Finset.coe_union, ← union_assoc]
      exact subset_union_left.trans subset_hull
    · rcases (hn j hj).lt_or_eq with h' | rfl
      · exact hull_closed j h' hX
      · rw [Finset.coe_union, ← union_assoc]
        exact subset_union_right.trans subset_hull
  refine ⟨hne, fun i hi ξ hξ ↦ ?_⟩
  obtain ⟨ζ, hζ, h⟩ := hcof ξ hξ
  have : Nonempty {j // j < s} := ⟨⟨i, hi⟩⟩
  obtain ⟨⟨j, hj⟩, hζj⟩ := mem_iUnion.mp (hull_iUnion (ι := {j // j < s}) (fun j ↦ j.val)
    (fun _ ↦ Iio γ ∪ p) (fun a b ↦ by
      rcases le_total a b with h | h
      · exact ⟨b, h, le_rfl, Subset.rfl, Subset.rfl⟩
      · exact ⟨a, le_rfl, h, Subset.rfl, Subset.rfl⟩) (fun j hj ↦ by
        obtain ⟨k, hk, hjk⟩ := hmax j hj
        exact ⟨⟨k, hk⟩, hjk⟩) (subset_iUnion_of_subset ⟨i, hi⟩ Subset.rfl) hζ)
  obtain ⟨k, hk, hik⟩ := hmax (max i j) (max_lt hi hj)
  exact ⟨k, hk, (le_max_left _ _).trans_lt hik, ζ,
    hull_mono ((le_max_right _ _).trans_lt hik).le Subset.rfl hζj, h⟩

omit [WellFoundedLT I] in
private theorem bounded_of_not_sing (h : ¬ M.Sing r δ) {η : Ordinal.{0}} (hη : η < δ)
    (p : Finset Ordinal.{0}) : ∃ ξ < δ, ∀ ζ ∈ M.H r (Iio η ∪ p), ζ < δ → ζ < ξ := by
  by_contra! hn
  exact h ⟨η, hη, p, fun ξ hξ ↦ by
    obtain ⟨ζ, h1, h2, h3⟩ := hn ξ hξ
    exact ⟨ζ, h1, h3, h2⟩⟩

omit [WellFoundedLT I] in
private theorem Approx.lt_sing {M : Machine I} (h : M.Approx δ γ p α r)
    (hcof : ∀ ξ < δ, ∃ ζ ∈ M.H s (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ) : r < s := by
  refine lt_of_not_ge fun hn ↦ ?_
  obtain ⟨ζ, hζ, h1, h2⟩ := hcof α h.below
  exact (h.closed ζ (hull_mono hn (union_subset_union_left _ (Iio_subset_Iio h.above.le)) hζ)
    h2).not_ge h1

/-- Approximations are cofinal in points of uncountable cofinality. -/
private theorem exists_approx (hs : M.Least s δ)
    (hδ : ∀ f : ℕ → Ordinal.{0}, (∀ n, f n < δ) → ∃ ξ < δ, ∀ n, f n < ξ) (hγ : γ < δ)
    (hcof : ∀ ξ < δ, ∃ ζ ∈ M.H s (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ) {i : Ordinal.{0}} (hi : i < δ) :
    ∃ α r, i < α ∧ M.Approx δ γ p α r := by
  have hlim (ξ : Ordinal.{0}) (hξ : ξ < δ) : ξ + 1 < δ := by
    obtain ⟨η, h1, h2⟩ := hδ (fun _ ↦ ξ) fun _ ↦ hξ
    exact (add_one_le_of_lt (h2 0)).trans_lt h1
  obtain ⟨⟨i₀, hi₀⟩, hnext⟩ := M.next hs hlim hγ hcof
  let Q := {q : Ordinal.{0} × I // q.1 < δ ∧ q.2 < s}
  have hstep (q : Q) : ∃ q' : Q, q.val.1 < q'.val.1 ∧ q.val.2 < q'.val.2 ∧
      (∀ ζ ∈ M.H q.val.2 (Iio q.val.1 ∪ p), ζ < δ → ζ < q'.val.1) ∧
      ∃ ζ ∈ M.H q'.val.2 (Iio γ ∪ p), q.val.1 ≤ ζ ∧ ζ < δ := by
    obtain ⟨⟨η, r⟩, hη, hr⟩ := q
    obtain ⟨ξ, hξ, hb⟩ := M.bounded_of_not_sing (hs.2 r hr) hη p
    obtain ⟨j, hj, hrj, h⟩ := hnext r hr η hη
    exact ⟨⟨(max ξ (η + 1), j), max_lt hξ (hlim η hη), hj⟩,
      (lt_add_one η).trans_le (le_max_right _ _), hrj,
      fun ζ h1 h2 ↦ (hb ζ h1 h2).trans_le (le_max_left _ _), h⟩
  choose g hg1 hg2 hg3 hg4 using hstep
  let q (n : ℕ) : Q := g^[n] ⟨(max i γ, i₀), max_lt hi hγ, hi₀⟩
  have hq (n : ℕ) : q (n + 1) = g (q n) := Function.iterate_succ_apply' _ _ _
  have ha : StrictMono fun n ↦ (q n).val.1 := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hq]
    exact hg1 _
  have hr : StrictMono fun n ↦ (q n).val.2 := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hq]
    exact hg2 _
  obtain ⟨ξ, hξ, hb⟩ := hδ (fun n ↦ (q n).val.1) fun n ↦ (q n).property.1
  have hbd : BddAbove (range fun n ↦ (q n).val.1) := ⟨ξ, by rintro _ ⟨n, rfl⟩; exact (hb n).le⟩
  let α := ⨆ n, (q n).val.1
  have hak (n : ℕ) : (q n).val.1 < α := (ha (Nat.lt_succ_self n)).trans_le (le_ciSup hbd (n + 1))
  have h0 : max i γ < α := hak 0
  have hcof' (ξ : Ordinal.{0}) (hξ : ξ < α) : ∃ n, ξ < (q n).val.1 := (lt_ciSup_iff hbd).mp hξ
  obtain ⟨t, -, -, h, -⟩ := M.exists_limit (δ := δ) (γ := γ) (p := p) (α := α)
    (fun n ↦ (q n).val.1) (fun n ↦ (q n).val.2) (fun n ↦ (q n).property.2) hak
    (fun k l ↦ ⟨max k l + 1, hr (by omega), hr (by omega), ha.monotone (by omega),
      ha.monotone (by omega)⟩) hcof' (fun k ↦ ⟨k + 1, by
        rw [hq]
        exact hg3 _⟩) (fun ξ hξ ↦ by
        obtain ⟨n, hn⟩ := hcof' ξ hξ
        obtain ⟨ζ, h1, h2, h3⟩ := hg4 (q n)
        rw [← hq] at h1
        exact ⟨n + 1, ζ, h1, hn.le.trans h2, h3⟩)
    ((ciSup_le' fun n ↦ (hb n).le).trans_lt hξ) ((le_max_right _ _).trans_lt h0)
  exact ⟨α, t, (le_max_left _ _).trans_lt h0, h⟩

/-- Limits of approximations in the special set. -/
private theorem spec_at_limit (hcof : ∀ ξ < δ, ∃ ζ ∈ M.H s (Iio γ ∪ p), ξ ≤ ζ ∧ ζ < δ)
    (hα : α < δ) (hS : M.Spec α)
    (hlim : ∀ i < α, ∃ j r, M.Approx δ γ p j r ∧ i < j ∧ j < α) :
    ∃ μ, M.Approx δ γ p α (M.bot (μ + Ordinal.omega0)) ∧
      ∀ i < M.bot (μ + Ordinal.omega0), ∃ j r, M.Approx δ γ p j r ∧ j < α ∧ i < r := by
  let K := {j : Ordinal.{0} // (∃ r, M.Approx δ γ p j r) ∧ j < α}
  have h0 : 0 < α := by
    obtain ⟨_, ⟨η, hη, -⟩, -⟩ := hS
    exact zero_le.trans_lt hη
  obtain ⟨j₀, r₀, hj₀, -, hj₀α⟩ := hlim 0 h0
  have : Nonempty K := ⟨⟨j₀, ⟨r₀, hj₀⟩, hj₀α⟩⟩
  choose r hr using fun k : K ↦ k.property.1
  obtain ⟨t, h1, h2, h3, h4⟩ := M.exists_limit (s := s) (δ := δ) (γ := γ) (p := p) (α := α)
    (fun k : K ↦ k.val) r (fun k ↦ (hr k).lt_sing hcof) (fun k ↦ k.property.2) (fun k l ↦ by
      obtain ⟨j, r', hj, h1, h2⟩ := hlim (max k.val l.val) (max_lt k.property.2 l.property.2)
      have hk : k.val < j := (le_max_left _ _).trans_lt h1
      have hl : l.val < j := (le_max_right _ _).trans_lt h1
      let m : K := ⟨j, ⟨r', hj⟩, h2⟩
      exact ⟨m, (hr k).lt (hr m) hk, (hr l).lt (hr m) hl, hk.le, hl.le⟩)
    (fun ξ hξ ↦ by
      obtain ⟨j, r', hj, h1, h2⟩ := hlim ξ hξ
      exact ⟨⟨j, ⟨r', hj⟩, h2⟩, h1⟩) (fun k ↦ ⟨k, (hr k).closed⟩)
    (fun ξ hξ ↦ by
      obtain ⟨j, r', hj, h1, h2⟩ := hlim ξ hξ
      let m : K := ⟨j, ⟨r', hj⟩, h2⟩
      obtain ⟨ζ, h3, h4, h5⟩ := (hr m).cofinal ξ h1
      exact ⟨m, ζ, h3, h4, h5.trans (h2.trans hα)⟩) hα (hj₀.above.trans hj₀α)
  obtain ⟨μ, rfl⟩ := M.spec_limit (fun k : K ↦ k.val) r h2 h1 (fun k ↦ k.property.2) hr h3 h4 hS
  exact ⟨μ, h3, fun i hi ↦ by
    obtain ⟨k, hk⟩ := h2 i hi
    exact ⟨k.val, r k, hr k, k.property.2, hk⟩⟩

/-- A cofinal subset without limits in the special set below `δ`. -/
private def Good (δ : Ordinal.{0}) : Prop :=
  ∃ C ⊆ Iio δ, (∀ i < δ, ∃ k ∈ C, i ≤ k) ∧
    ∀ a < δ, M.Spec a → ∃ i < a, ∀ j ∈ C, j < a → j ≤ i

private theorem good_of_uncountable (hs : ∃ s, M.Sing s δ)
    (hδ : ∀ f : ℕ → Ordinal.{0}, (∀ n, f n < δ) → ∃ ξ < δ, ∀ n, f n < ξ) : M.Good δ := by
  let s := wellFounded_lt.min {s | M.Sing s δ} hs
  have hs : M.Least s δ := ⟨wellFounded_lt.min_mem {s | M.Sing s δ} hs,
    fun j hj h ↦ wellFounded_lt.not_lt_min {s | M.Sing s δ} h hj⟩
  obtain ⟨γ, hγ, p, hcof⟩ := hs.1
  let E := {a | ∃ r, M.Approx δ γ p a r}
  let Z := {a | a < δ ∧ M.Spec a ∧ ∀ i < a, ∃ j r, M.Approx δ γ p j r ∧ i < j ∧ j < a}
  by_cases hZ : ∃ z < δ, ∀ a ∈ Z, a ≤ z
  · obtain ⟨z, hz, hb⟩ := hZ
    refine ⟨E ∩ Ioi z, fun a ha ↦ ha.1.choose_spec.below, fun i hi ↦ ?_, fun a ha hS ↦ ?_⟩
    · obtain ⟨α, r, h1, h2⟩ := M.exists_approx hs hδ hγ hcof (max_lt hi hz)
      exact ⟨α, ⟨⟨r, h2⟩, (le_max_right _ _).trans_lt h1⟩, (le_max_left _ _).trans h1.le⟩
    · by_contra! hn
      have haZ : a ∈ Z := ⟨ha, hS, fun i hi ↦ by
        obtain ⟨j, ⟨⟨r, hr⟩, -⟩, h1, h2⟩ := hn i hi
        exact ⟨j, r, hr, h2, h1⟩⟩
      obtain ⟨_, ⟨η, hη, -⟩, -⟩ := hS
      obtain ⟨j, ⟨-, hj⟩, h1, -⟩ := hn η hη
      exact ((hb a haZ).trans_lt hj).not_gt h1
  · push Not at hZ
    refine ⟨Z, fun a ha ↦ ha.1, fun i hi ↦ ?_, fun a ha hS ↦ ?_⟩
    · obtain ⟨a, ha, h⟩ := hZ i hi
      exact ⟨a, ha, h.le⟩
    · by_contra! hn
      have key (z : Ordinal.{0}) (hz : z ∈ Z) := M.spec_at_limit hcof hz.1 hz.2.1 hz.2.2
      obtain ⟨μ, h1, h2⟩ := M.spec_at_limit hcof ha hS fun i hi ↦ by
        obtain ⟨j, hj, h1, h2⟩ := hn i hi
        obtain ⟨ν, hν, -⟩ := key j hj
        exact ⟨j, _, hν, h2, h1⟩
      obtain ⟨j, r, hj, hja, hμ⟩ := h2 (M.bot μ) (M.bot_mono (by simp))
      obtain ⟨z, hz, hza, hjz⟩ := hn j hja
      obtain ⟨ν, hν, -⟩ := key z hz
      have h3 := M.bot_mono.lt_iff_lt.mp (hν.lt h1 hza)
      have h4 : ν + Ordinal.omega0 ≤ μ := by
        obtain ⟨n, hn⟩ := lt_add_omega.mp h3
        refine le_of_not_gt fun hlt ↦ hn.not_ge ?_
        obtain ⟨m, hm⟩ := lt_add_omega.mp hlt
        calc μ + n ≤ ν + m + n := by gcongr
          _ = ν + ((m + n : ℕ) : Ordinal.{0}) := by rw [add_assoc, Nat.cast_add]
          _ ≤ ν + Ordinal.omega0 := by gcongr; exact (Ordinal.natCast_lt_omega0 _).le
      exact ((hμ.trans (hj.lt hν hjz)).trans_le (M.bot_mono.monotone h4)).false

omit [WellFoundedLT I] in
/-- Special points have countable cofinality. -/
private theorem Spec.ladder (h : M.Spec α) :
    ∃ l : ℕ → Ordinal.{0}, (∀ n, l n < α) ∧ ∀ i < α, ∃ n, i < l n := by
  obtain ⟨μ, ⟨γ, hγ, p, hcof⟩, hm⟩ := h
  choose l hl hb using fun n : ℕ ↦ M.bounded_of_not_sing
    (hm (M.bot (μ + n)) (M.bot_mono (by simp))) hγ p
  refine ⟨l, hl, fun i hi ↦ ?_⟩
  obtain ⟨ζ, hζ, h1, h2⟩ := hcof i hi
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hull_iUnion (fun n : ℕ ↦ M.bot (μ + n)) (fun _ ↦ Iio γ ∪ p)
    (fun a b ↦ ⟨max a b, M.bot_mono.monotone (by gcongr; exact le_max_left _ _),
      M.bot_mono.monotone (by gcongr; exact le_max_right _ _), Subset.rfl, Subset.rfl⟩)
    (fun j hj ↦ by
      obtain ⟨n, hn⟩ := lt_add_omega.mp (M.lt_bot.mp hj)
      exact ⟨n, M.lt_bot.mpr hn⟩) (subset_iUnion_of_subset 0 Subset.rfl) hζ)
  exact ⟨n, h1.trans_lt (hb n ζ hn h2)⟩

end Machine

/-! ### Stationarity -/

namespace Machine

variable {I : Type 1} [LinearOrder I] [WellFoundedLT I] (M : Machine I)

omit [WellFoundedLT I] in
/-- Special points occur in every closed unbounded set. -/
private theorem exists_spec {κ Ω : Ordinal.{0}} (hκ : κ + 1 < Ω)
    (hsmall : ∀ (s : I), ∀ η < Ω, ∀ p : Finset Ordinal.{0},
      ∃ ξ < Ω, ∀ ζ ∈ M.H s (Iio η ∪ p), ζ < Ω → ζ < ξ)
    (hΩ : ∀ f : ℕ → Ordinal.{0}, (∀ n, f n < Ω) → ∃ ξ < Ω, ∀ n, f n < ξ)
    {C : Set Ordinal.{0}} (hC : ∀ i < Ω, ∃ c ∈ C, i < c ∧ c < Ω)
    (hcl : ∀ a < Ω, 0 < a → (∀ i < a, ∃ c ∈ C, i < c ∧ c < a) → a ∈ C) :
    ∃ α ∈ C, κ < α ∧ α < Ω ∧ M.Spec α := by
  classical
  choose! ρ hρC hρ hρΩ using hC
  obtain ⟨s₀, p₀, hdec⟩ := M.decode ρ Ω
  obtain ⟨m, hm⟩ := (p₀ : Set Ordinal.{0}).toFinite.bddAbove
  let μ := max m (max Ω (M.lvl s₀ + 1))
  have hΩμ : Ω ≤ μ := (le_max_left _ _).trans (le_max_right _ _)
  let p := insert μ (insert Ω p₀)
  have hpμ : ∀ ξ ∈ p, ξ ≤ μ := fun ξ hξ ↦ by
    rcases Finset.mem_insert.mp hξ with rfl | hξ
    · exact le_rfl
    rcases Finset.mem_insert.mp hξ with rfl | hξ
    · exact hΩμ
    · exact (hm hξ).trans (le_max_left _ _)
  have hstep (n : ℕ) (η : Iio Ω) : ∃ η' : Iio Ω,
      (∀ ζ ∈ M.H (M.bot (μ + n)) (Iio η.val ∪ (insert η.val p : Finset Ordinal.{0})),
        ζ < Ω → ζ < η'.val) ∧
      ∃ i, M.lvl i = μ + n ∧ M.out i = {η'.val} ∧
        (M.ords i : Set Ordinal.{0}) ⊆
          {μ + ↑n, η.val, Ω} ∪ (insert η.val p : Finset Ordinal.{0}) := by
    have hη : η.val ≤ μ := (show η.val < Ω from η.property).le.trans hΩμ
    have hμn : μ ≤ μ + n := le_self_add
    obtain ⟨i, h1, h2, η', h3, h4, h5⟩ := M.bound (μ + n) η.val (hη.trans hμn) Ω (hΩμ.trans hμn)
      (insert η.val p) fun ξ hξ ↦ by
        rcases Finset.mem_insert.mp hξ with rfl | hξ
        · exact hη.trans hμn
        · exact (hpμ ξ hξ).trans hμn
    obtain ⟨ξ, hξ, hb⟩ := hsmall (M.bot (μ + n)) η.val η.property (insert η.val p)
    exact ⟨⟨η', (h5 ξ hb).trans_lt hξ⟩, h4, i, h1, h3, h2⟩
  choose g hg hgi using hstep
  let η (n : ℕ) : Iio Ω := Nat.rec ⟨κ + 1, hκ⟩ g n
  have hη (n : ℕ) : η (n + 1) = g n (η n) := rfl
  have hmono : StrictMono fun n ↦ (η n).val := strictMono_nat_of_lt_succ fun n ↦
    hg n (η n) _ (subset_hull (Or.inr (Finset.mem_insert_self _ _))) (η n).property
  obtain ⟨ξ, hξ, hb⟩ := hΩ (fun n ↦ (η n).val) fun n ↦ (η n).property
  have hbd : BddAbove (range fun n ↦ (η n).val) := ⟨ξ, by rintro _ ⟨n, rfl⟩; exact (hb n).le⟩
  let α := ⨆ n, (η n).val
  have hαΩ : α < Ω := (ciSup_le' fun n ↦ (hb n).le).trans_lt hξ
  have hak (n : ℕ) : (η n).val < α := (hmono (Nat.lt_succ_self n)).trans_le (le_ciSup hbd (n + 1))
  have hcof (ξ : Ordinal.{0}) (hξ : ξ < α) : ∃ n, ξ < (η n).val := (lt_ciSup_iff hbd).mp hξ
  let q := insert (κ + 1) p
  let r (n : ℕ) := M.bot (μ + n)
  let t := M.bot (μ + Ordinal.omega0)
  have hr : StrictMono r := fun a b hab ↦ M.bot_mono (by gcongr)
  have hrt (n : ℕ) : r n < t := M.bot_mono (by simp)
  have hlt (i : I) (hi : i < t) : ∃ n, i < r n := by
    obtain ⟨n, hn⟩ := lt_add_omega.mp (M.lt_bot.mp hi)
    exact ⟨n, M.lt_bot.mpr hn⟩
  -- the sequence belongs to the closure
  have hμn (n : ℕ) (X : Set Ordinal.{0}) (hX : μ ∈ X) : μ + n ∈ M.H (r n) X := by
    induction n with
    | zero => simpa using subset_hull hX
    | succ n ih =>
      have h := hull_closed (r n) (hr (Nat.lt_succ_self n)) (X := X) (ords := M.ords)
        (out := M.out)
      rw [M.ords_bot, M.out_bot, Finset.coe_singleton, Finset.coe_singleton, singleton_subset_iff,
        singleton_subset_iff] at h
      rw [Nat.cast_succ, ← add_assoc]
      exact h (hull_mono (hr (Nat.lt_succ_self n)).le Subset.rfl ih)
  have hμq : μ ∈ Iio (0 : Ordinal.{0}) ∪ (q : Set Ordinal.{0}) :=
    Or.inr (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
  have hηn (n : ℕ) : (η n).val ∈ M.H (r n) (Iio 0 ∪ q) := by
    induction n with
    | zero => exact subset_hull (Or.inr (Finset.mem_insert_self _ _))
    | succ n ih =>
      obtain ⟨i, h1, h2, h3⟩ := hgi n (η n)
      have hsub : M.H (r n) (Iio 0 ∪ q) ⊆ M.H (r (n + 1)) (Iio 0 ∪ q) :=
        hull_mono (hr (Nat.lt_succ_self n)).le Subset.rfl
      have h := hull_closed (X := Iio 0 ∪ (q : Set Ordinal.{0})) (ords := M.ords) (out := M.out) i
        (show i < r (n + 1) from M.lt_bot.mpr (by rw [h1]; gcongr; exact Nat.lt_succ_self n))
      rw [h2, Finset.coe_singleton, singleton_subset_iff] at h
      rw [hη]
      refine h (h3.trans ?_)
      have hpq : (p : Set Ordinal.{0}) ⊆ M.H (r (n + 1)) (Iio 0 ∪ q) := fun x hx ↦
        subset_hull (Or.inr (Finset.mem_insert_of_mem hx))
      rintro x (h | h)
      · rcases h with rfl | rfl | rfl
        · exact hsub (hμn n _ hμq)
        · exact hsub ih
        · exact hpq (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))
      · rcases Finset.mem_insert.mp h with rfl | h
        · exact hsub ih
        · exact hpq h
  have h0 : 0 < α := zero_le.trans_lt (hak 0)
  have hqk (k : ℕ) : Iio (η k).val ∪ (q : Set Ordinal.{0}) ⊆
      Iio (η k).val ∪ (insert (η k).val p : Finset Ordinal.{0}) := by
    rintro x (hx | hx)
    · exact Or.inl hx
    · rcases Finset.mem_insert.mp hx with rfl | hx
      · rcases k with _ | k
        · exact Or.inr (Finset.mem_insert_self _ _)
        · exact Or.inl (hmono (Nat.succ_pos k))
      · exact Or.inr (Finset.mem_insert_of_mem hx)
  obtain ⟨h1, h2⟩ := M.approx_limit (δ := Ω) (γ := 0) (p := q) (α := α)
    (fun n ↦ (η n).val) r hak (fun k l ↦ ⟨max k l + 1,
      hr (show k < _ by omega), hr (show l < _ by omega),
      hmono.monotone ((le_max_left k l).trans (Nat.le_succ _)),
      hmono.monotone ((le_max_right k l).trans (Nat.le_succ _))⟩) hrt hlt hcof
    (fun k ↦ ⟨k + 1, fun ζ hζ ↦ hg k (η k) ζ (hull_mono le_rfl (hqk k) hζ)⟩)
    (fun ξ hξ ↦ by
      obtain ⟨n, hn⟩ := hcof ξ hξ
      exact ⟨n, _, hηn n, hn.le, (η n).property⟩) hαΩ h0
  let A := M.H t (Iio α ∪ q)
  have hA : Closed M.ords M.out t A := hull_closed
  have hαA : Iio α ⊆ A := subset_union_left.trans subset_hull
  have hqA : (q : Set Ordinal.{0}) ⊆ A := subset_union_right.trans subset_hull
  have hμA (n : ℕ) : μ + n ∈ A := hull_mono (hrt n).le Subset.rfl
    (hμn n (Iio α ∪ q) (Or.inr (Finset.mem_insert_of_mem (Finset.mem_insert_self _ _))))
  refine ⟨α, hcl α hαΩ h0 fun i hi ↦ ?_, ((lt_add_one κ).trans (hak 0)), hαΩ, ?_⟩
  · have hiΩ := hi.trans hαΩ
    refine ⟨ρ i, hρC i hiΩ, hρ i hiΩ, h1.closed _ ?_ (hρΩ i hiΩ)⟩
    refine hdec A (hA.mono ?_) (fun x hx ↦ hqA ?_) i hiΩ (hαA hi)
    · refine (M.lt_bot.mpr ?_).le
      refine (lt_add_one _).trans_le (((le_max_right _ _).trans (le_max_right _ _)).trans
        (show μ ≤ _ from le_self_add))
    · exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hx))
  · obtain ⟨π, β, hc⟩ := exists_collapse (A := A) (M.hull_bdd
      (bddAbove_Iio.union q.bddAbove) t)
    have hπ (n : ℕ) : π (μ + n) = π μ + n := by
      induction n with
      | zero => simp
      | succ n ih =>
        have h := hμA (n + 1)
        rw [Nat.cast_succ, ← add_assoc] at h ⊢
        rw [hc.succ (hμA n) h, ih, add_assoc]
    refine ⟨π μ, M.least_of_cuts hA hc ⟨fun j hj ↦ ?_, fun j hj x hx ↦ ?_⟩
      hαA h2 h0 hqA h1.cofinal⟩
    · rw [M.lt_bot, M.lt_bot, M.lvl_map hc.1 hj, lt_add_omega, lt_add_omega]
      exact exists_congr fun n ↦ by rw [← hπ, hc.1.lt_iff_lt (hj (M.lvl_mem j)) (hμA n)]
    · obtain ⟨n, hn⟩ := lt_add_omega.mp (M.lt_bot.mp hj)
      rw [← hπ] at hn
      exact ((M.ords_le j x hx).trans_lt hn).trans (hc.2.le (mem_image_of_mem π (hμA n)))

/-- Every point between a cardinal and its successor is good. -/
private theorem good {κ δ : Ordinal.{0}} (hδ : κ < δ)
    (hs : (∀ ξ < δ, ξ + 1 < δ) → ∃ s, M.Sing s δ) : M.Good δ := by
  by_cases hlim : ∀ ξ < δ, ξ + 1 < δ
  swap
  · push Not at hlim
    obtain ⟨ξ, hξ, h⟩ := hlim
    refine ⟨{ξ}, singleton_subset_iff.mpr hξ, fun i hi ↦ ⟨ξ, rfl, ?_⟩, fun a ha hS ↦ ?_⟩
    · exact lt_add_one_iff.mp (hi.trans_le h)
    · obtain ⟨_, ⟨η, hη, -⟩, -⟩ := hS
      refine ⟨η, hη, fun j hj hja ↦ ?_⟩
      obtain rfl : j = ξ := hj
      exact ((lt_add_one_iff.mp (ha.trans_le h)).not_gt hja).elim
  by_cases h : ∀ f : ℕ → Ordinal.{0}, (∀ n, f n < δ) → ∃ ξ < δ, ∀ n, f n < ξ
  · exact M.good_of_uncountable (hs hlim) h
  push Not at h
  obtain ⟨f, hf, hcof⟩ := h
  let g (n : ℕ) : Ordinal.{0} := (Finset.range (n + 1)).sup f
  have hg (n : ℕ) : g n < δ := (Finset.sup_lt_iff (zero_le.trans_lt hδ)).mpr fun k _ ↦ hf k
  have hmono : Monotone g := fun a b hab ↦ Finset.sup_mono (Finset.range_mono (by omega))
  have hcofg (i : Ordinal.{0}) (hi : i < δ) : ∃ n, i ≤ g n := by
    obtain ⟨n, hn⟩ := hcof i hi
    exact ⟨n, hn.trans (Finset.le_sup (f := f) (Finset.self_mem_range_succ n))⟩
  refine ⟨range g, range_subset_iff.mpr hg, fun i hi ↦ ?_, fun a ha hS ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hcofg i hi
    exact ⟨_, mem_range_self n, hn⟩
  · obtain ⟨N, hN⟩ := hcofg a ha
    obtain ⟨_, ⟨η, hη, -⟩, -⟩ := hS
    have hfin : (range g ∩ Iio a).Finite := by
      refine ((Finset.range N).finite_toSet.image g).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, Finset.mem_coe.mpr (Finset.mem_range.mpr (lt_of_not_ge fun h ↦
        (hN.trans (hmono h)).not_gt hn)), rfl⟩
    rcases (range g ∩ Iio a).eq_empty_or_nonempty with he | he
    · exact ⟨η, hη, fun j hj hja ↦ ((he.le ⟨hj, hja⟩ : j ∈ (∅ : Set Ordinal.{0}))).elim⟩
    · obtain ⟨j, hj, hm⟩ := hfin.exists_maximalFor id _ he
      exact ⟨j, hj.2, fun k hk hka ↦ le_of_not_gt fun hlt ↦ (hm ⟨hk, hka⟩ hlt.le).not_gt hlt⟩

end Machine

/-! ### Avoiding sequences from machines -/

section Transfer

private theorem exists_bound {c : Cardinal.{0}} (hc : ℵ₀ ≤ c) {B : Set Ordinal.{0}}
    (hB : #B ≤ lift.{1} c) :
    ∃ ξ < (succ c).ord, ∀ b ∈ B, b < (succ c).ord → b < ξ := by
  let W := (succ c).ord.ToType
  let e : Iio (succ c).ord ≃o W := Ordinal.ToType.mk
  let T : Set W := {w | (e.symm w).val ∈ B}
  have hT : #T ≤ c := by
    refine lift_le.{1}.mp (le_trans ?_ hB)
    have h := lift_mk_le_lift_mk_of_injective (α := T) (β := B)
      (f := fun w ↦ ⟨(e.symm w.val).val, w.property⟩) fun x y h ↦ by
        have h' : (e.symm x.val).val = (e.symm y.val).val := congrArg (fun b : B ↦ b.val) h
        exact Subtype.ext (e.symm.injective (Subtype.ext h'))
    rwa [lift_id'.{0, 1}] at h
  have hn : ¬ IsCofinal T := fun h ↦ by
    have h1 := (cof_le h).trans hT
    rw [show cof W = _ from (Ordinal.cof_toType _).trans (isRegular_succ hc).cof_ord] at h1
    exact h1.not_gt (lt_succ c)
  obtain ⟨w, hw⟩ := not_isCofinal_iff.mp hn
  refine ⟨(e.symm w).val, (e.symm w).property, fun b hb hlt ↦ ?_⟩
  have h := hw (e ⟨b, hlt⟩) (by
    change (e.symm (e ⟨b, hlt⟩)).val ∈ B
    rwa [e.symm_apply_apply])
  have h := e.symm.lt_iff_lt.mpr h
  rw [e.symm_apply_apply] at h
  exact h

variable {I : Type 1} [LinearOrder I] [WellFoundedLT I]

omit [WellFoundedLT I] in
private theorem Machine.exists_sing (M : Machine I) {κ δ : Ordinal.{0}} (hδ : κ < δ)
    (h : δ.card ≤ κ.card) : ∃ s, M.Sing s δ := by
  have hle : #(Iio δ) ≤ #(Iio κ) := by
    rw [Ordinal.cardinalMk_Iio, Ordinal.cardinalMk_Iio]
    exact lift_le.mpr h
  obtain ⟨f⟩ := hle
  let ρ (i : Ordinal.{0}) : Ordinal.{0} := by
    classical exact if h : ∃ x : Iio δ, (f x).val = i then h.choose.val else 0
  have hρ (x : Iio δ) : ρ (f x).val = x.val := by
    have h : ∃ y : Iio δ, (f y).val = (f x).val := ⟨x, rfl⟩
    have he : ρ (f x).val = h.choose.val := dite_eq_left h
    rw [he]
    exact congrArg Subtype.val (f.injective (Subtype.ext h.choose_spec))
  obtain ⟨s, p, hs⟩ := M.decode ρ κ
  refine ⟨s, κ, hδ, p, fun ξ hξ ↦ ⟨ξ, ?_, le_rfl, hξ⟩⟩
  refine mem_of_eq_of_mem (hρ ⟨ξ, hξ⟩).symm
    (hs _ hull_closed (subset_union_right.trans subset_hull) _
    (f ⟨ξ, hξ⟩).property (subset_hull (Or.inl (f ⟨ξ, hξ⟩).property)))

private theorem allAvoid (M : Machine I) : AllAvoid := by
  classical
  intro c hc
  let κ := c.ord
  let Ω := (succ c).ord
  let W := Ω.ToType
  let e : Iio Ω ≃o W := Ordinal.ToType.mk
  let v (w : W) : Ordinal.{0} := (e.symm w).val
  have hvΩ (w : W) : v w < Ω := (e.symm w).property
  have hv (a b : W) : v a < v b ↔ a < b := e.symm.lt_iff_lt
  have hv' (a b : W) : v a ≤ v b ↔ a ≤ b := e.symm.le_iff_le
  have hve (ξ : Ordinal.{0}) (hξ : ξ < Ω) : ∃ w, v w = ξ :=
    ⟨e ⟨ξ, hξ⟩, congrArg Subtype.val (e.symm_apply_apply _)⟩
  have hlim : IsSuccLimit Ω := isSuccLimit_ord (hc.trans (le_succ c))
  have hκΩ : κ < Ω := ord_lt_ord.mpr (lt_succ c)
  have hgood (b : W) (hb : κ < v b) : M.Good (v b) := M.good hb fun _ ↦ M.exists_sing hb (by
    rw [card_ord]
    exact lt_succ_iff.mp (lt_ord.mp (hvΩ b)))
  choose! C hC hcof hav using hgood
  refine ⟨{
    S := {w | κ < v w ∧ M.Spec (v w)}
    stat := fun T hT ↦ ?_
    ladders := fun a ha ↦ ?_
    C := fun b ↦ if κ < v b then {w | v w ∈ C b} else Iio b
    below := fun b w hw ↦ ?_
    cof := fun b i hi ↦ ?_
    avoids := fun a ha b hab ↦ ?_ }⟩
  · obtain ⟨α, ⟨w, hw, rfl⟩, h1, -, h2⟩ := M.exists_spec (κ := κ) (Ω := Ω) (C := v '' T)
      (hlim.add_one_lt hκΩ) (fun s η hη p ↦ exists_bound hc (M.mk_hull_le (aleph0_le_lift.mpr hc)
        ((mk_union_le _ _).trans (add_le_of_le (aleph0_le_lift.mpr hc) (by
          rw [Ordinal.cardinalMk_Iio]
          exact lift_le.mpr (lt_succ_iff.mp (lt_ord.mp hη)))
          ((p.finite_toSet.lt_aleph0.le).trans (aleph0_le_lift.mpr hc)))) s))
      (fun f hf ↦ by
        obtain ⟨ξ, hξ, h⟩ := exists_bound hc (B := range f)
          ((countable_range f).le_aleph0.trans (aleph0_le_lift.mpr hc))
        exact ⟨ξ, hξ, fun n ↦ h _ (mem_range_self n) (hf n)⟩)
      (fun i hi ↦ by
        obtain ⟨w, hw⟩ := hve (i + 1) (hlim.add_one_lt hi)
        obtain ⟨x, hx, hwx⟩ := hT.isCofinal w
        exact ⟨v x, mem_image_of_mem v hx, (lt_add_one i).trans_le (hw.ge.trans
          ((hv' _ _).mpr hwx)), hvΩ x⟩)
      (fun a ha h0 h ↦ by
        obtain ⟨w, rfl⟩ := hve a ha
        refine mem_image_of_mem v (hT.dirSupClosed (d := T ∩ Iio w) inter_subset_left ?_
          (Std.Total.directedOn _) ⟨fun x hx ↦ (show x < w from hx.2).le, fun x hx ↦ ?_⟩)
        · obtain ⟨_, ⟨x, hx, rfl⟩, -, h2⟩ := h 0 h0
          exact ⟨x, hx, (hv _ _).mp h2⟩
        · refine le_of_not_gt fun hlt ↦ ?_
          obtain ⟨_, ⟨y, hy, rfl⟩, h1, h2⟩ := h (v x) ((hv _ _).mpr hlt)
          exact ((hv _ _).mp h1).not_ge (hx ⟨hy, (hv _ _).mp h2⟩))
    exact ⟨w, ⟨h1, h2⟩, hw⟩
  · obtain ⟨l, hl, h⟩ := ha.2.ladder
    choose f hf using fun n ↦ hve (l n) ((hl n).trans (hvΩ a))
    refine ⟨f, fun n ↦ (hv _ _).mp (by rw [hf]; exact hl n), fun i hi ↦ ?_⟩
    obtain ⟨n, hn⟩ := h (v i) ((hv _ _).mpr hi)
    exact ⟨n, (hv _ _).mp (by rwa [hf])⟩
  · split_ifs at hw with h
    · exact (hv _ _).mp (hC b h hw)
    · exact hw
  · split_ifs with h
    · obtain ⟨k, hk, hik⟩ := hcof b h (v i) ((hv _ _).mpr hi)
      obtain ⟨w, rfl⟩ := hve k ((hC b h hk).trans (hvΩ b))
      exact ⟨w, hk, (hv' _ _).mp hik⟩
    · exact ⟨i, hi, le_rfl⟩
  · have h : κ < v b := ha.1.trans ((hv _ _).mpr hab)
    obtain ⟨i, hi, hb⟩ := hav b h (v a) ((hv _ _).mpr hab) ha.2
    obtain ⟨w, rfl⟩ := hve i (hi.trans (hvΩ a))
    refine ⟨w, (hv _ _).mp hi, fun j hj hja ↦ (hv' _ _).mp (hb _ ?_ ((hv _ _).mpr hja))⟩
    rwa [ite_eq_left h] at hj

end Transfer

/-! ### Terms for constructible sets -/

open TopologyByExample.Forcing

section Terms

/-- Terms naming constructible sets and finite assignments. -/
private inductive Tm (O : Type*) : Type _
  /-- The empty assignment. -/
  | nil
  /-- An assignment with a new first entry. -/
  | cons (a b : Tm O)
  /-- Two assignments at the even and the odd variables. -/
  | mix (a b : Tm O)
  /-- The subset of a level defined by a formula at an assignment. -/
  | node (μ : O) (φ : ZFFormula) (t : Tm O)

deriving instance Countable for ZFFormula
deriving instance Countable for Tm

namespace Tm

variable {O P Q : Type*}

/-- Replacement of ordinals. -/
private def map (f : O → P) : Tm O → Tm P
  | nil => nil
  | cons a b => cons (map f a) (map f b)
  | mix a b => mix (map f a) (map f b)
  | node μ φ t => node (f μ) φ (map f t)

/-- The entries of an assignment. -/
private def comp : Tm O → ℕ → Tm O
  | nil, _ => nil
  | cons a _, 0 => a
  | cons _ b, i + 1 => comp b i
  | mix a b, i => if i % 2 = 0 then comp a (i / 2) else comp b (i / 2)
  | node _ _ _, _ => nil

/-- Terms given by a definition over a level. -/
private def IsNode : Tm O → Prop
  | node _ _ _ => True
  | _ => False

private theorem map_map (f : O → P) (g : P → Q) (t : Tm O) : (t.map f).map g = t.map (g ∘ f) := by
  induction t with
  | nil => rfl
  | cons a b ha hb => simp only [map, ha, hb]
  | mix a b ha hb => simp only [map, ha, hb]
  | node μ φ t ih => simp only [map, ih, Function.comp_apply]

private theorem comp_map (f : O → P) (t : Tm O) (i : ℕ) : (t.map f).comp i = (t.comp i).map f := by
  induction t generalizing i with
  | nil => rfl
  | cons a b ha hb => cases i with
    | zero => rfl
    | succ i => exact hb i
  | mix a b ha hb =>
    simp only [map, comp]
    split_ifs
    · exact ha _
    · exact hb _
  | node μ φ t ih => rfl

private theorem isNode_map (f : O → P) (t : Tm O) : (t.map f).IsNode ↔ t.IsNode := by
  cases t <;> rfl

/-- The ordinals which occur. -/
private def ords : Tm Ordinal.{0} → Finset Ordinal.{0}
  | nil => ∅
  | cons a b => ords a ∪ ords b
  | mix a b => ords a ∪ ords b
  | node μ _ t => insert μ (ords t)

/-- Parameters occur below the level of their definition. -/
private def Valid : Tm Ordinal.{0} → Prop
  | nil => True
  | cons a b => Valid a ∧ Valid b
  | mix a b => Valid a ∧ Valid b
  | node μ _ t => Valid t ∧ ∀ ξ ∈ ords t, ξ < μ

/-- The set named by a term, and the assignment which it gives. -/
private def den : Tm Ordinal.{0} → ZFSet.{0} × (ℕ → ZFSet.{0})
  | nil => (∅, fun _ ↦ ∅)
  | cons a b => (∅, envCons (den a).1 (den b).2)
  | mix a b => (∅, fun i ↦ if i % 2 = 0 then (den a).2 (i / 2) else (den b).2 (i / 2))
  | node μ φ t =>
    (ZFSet.sep (fun x ↦ Realize {z | z ∈ lStage μ} φ (envCons x (den t).2)) (lStage μ), fun _ ↦ ∅)

private abbrev val (t : Tm Ordinal.{0}) : ZFSet.{0} := t.den.1

private abbrev env (t : Tm Ordinal.{0}) : ℕ → ZFSet.{0} := t.den.2

private theorem env_eq (t : Tm Ordinal.{0}) (i : ℕ) : t.env i = (t.comp i).val := by
  induction t generalizing i with
  | nil => rfl
  | cons a b ha hb => cases i with
    | zero => rfl
    | succ i => exact hb i
  | mix a b ha hb =>
    simp only [env, val, den, comp] at ha hb ⊢
    split_ifs
    · exact ha _
    · exact hb _
  | node μ φ t ih => rfl

private theorem ords_comp (t : Tm Ordinal.{0}) (i : ℕ) : (t.comp i).ords ⊆ t.ords := by
  induction t generalizing i with
  | nil => rfl
  | cons a b ha hb => cases i with
    | zero => exact Finset.subset_union_left
    | succ i => exact (hb i).trans Finset.subset_union_right
  | mix a b ha hb =>
    simp only [comp, ords]
    split_ifs
    · exact (ha _).trans Finset.subset_union_left
    · exact (hb _).trans Finset.subset_union_right
  | node μ φ t ih => exact Finset.empty_subset _

private theorem valid_comp {t : Tm Ordinal.{0}} (h : t.Valid) (i : ℕ) : (t.comp i).Valid := by
  induction t generalizing i with
  | nil => exact trivial
  | cons a b ha hb => cases i with
    | zero => exact h.1
    | succ i => exact hb h.2 i
  | mix a b ha hb =>
    simp only [comp]
    split_ifs
    · exact ha h.1 _
    · exact hb h.2 _
  | node μ φ t ih => exact trivial

private theorem ords_map (f : Ordinal.{0} → Ordinal.{0}) (t : Tm Ordinal.{0}) :
    (t.map f).ords = t.ords.image f := by
  induction t with
  | nil => rfl
  | cons a b ha hb => simp only [map, ords, ha, hb, Finset.image_union]
  | mix a b ha hb => simp only [map, ords, ha, hb, Finset.image_union]
  | node μ φ t ih => simp only [map, ords, ih, Finset.image_insert]

private theorem map_congr {f g : Ordinal.{0} → O} {t : Tm Ordinal.{0}}
    (h : ∀ ξ ∈ t.ords, f ξ = g ξ) : t.map f = t.map g := by
  induction t with
  | nil => rfl
  | cons a b ha hb =>
    simp only [map, ha fun ξ hξ ↦ h ξ (Finset.mem_union_left _ hξ),
      hb fun ξ hξ ↦ h ξ (Finset.mem_union_right _ hξ)]
  | mix a b ha hb =>
    simp only [map, ha fun ξ hξ ↦ h ξ (Finset.mem_union_left _ hξ),
      hb fun ξ hξ ↦ h ξ (Finset.mem_union_right _ hξ)]
  | node μ φ t ih =>
    simp only [map, ih fun ξ hξ ↦ h ξ (Finset.mem_insert_of_mem hξ),
      h μ (Finset.mem_insert_self _ _)]

private theorem map_id' (t : Tm O) : t.map id = t := by
  induction t with
  | nil => rfl
  | cons a b ha hb => simp only [map, ha, hb]
  | mix a b ha hb => simp only [map, ha, hb]
  | node μ φ t ih => simp only [map, ih, id]

private theorem map_inj {f : Ordinal.{0} → O} {A : Set Ordinal.{0}} (hf : InjOn f A)
    {t u : Tm Ordinal.{0}} (ht : (t.ords : Set Ordinal.{0}) ⊆ A)
    (hu : (u.ords : Set Ordinal.{0}) ⊆ A) (h : t.map f = u.map f) : t = u := by
  have key (t : Tm Ordinal.{0}) (ht : (t.ords : Set Ordinal.{0}) ⊆ A) :
      (t.map f).map (Function.invFunOn f A) = t := by
    rw [map_map]
    exact (map_congr (g := id) fun ξ hξ ↦ hf.leftInvOn_invFunOn (ht hξ)).trans (map_id' t)
  rw [← key t ht, h, key u hu]

private theorem valid_map {f : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}}
    (hf : StrictMonoOn f A) {t : Tm Ordinal.{0}} (ht : (t.ords : Set Ordinal.{0}) ⊆ A)
    (h : t.Valid) : (t.map f).Valid := by
  induction t with
  | nil => exact trivial
  | cons a b ha hb =>
    rw [ords, Finset.coe_union, union_subset_iff] at ht
    exact ⟨ha ht.1 h.1, hb ht.2 h.2⟩
  | mix a b ha hb =>
    rw [ords, Finset.coe_union, union_subset_iff] at ht
    exact ⟨ha ht.1 h.1, hb ht.2 h.2⟩
  | node μ φ t ih =>
    rw [ords, Finset.coe_insert, insert_subset_iff] at ht
    refine ⟨ih ht.2 h.1, fun ξ hξ ↦ ?_⟩
    rw [ords_map, Finset.mem_image] at hξ
    obtain ⟨ζ, hζ, rfl⟩ := hξ
    exact hf (ht.2 hζ) ht.1 (h.2 ζ hζ)

private theorem ords_node_le {μ : Ordinal.{0}} {φ : ZFFormula} {t : Tm Ordinal.{0}}
    (h : (node μ φ t).Valid) : ∀ ξ ∈ (node μ φ t).ords, ξ ≤ μ := fun ξ hξ ↦ by
  rcases Finset.mem_insert.mp hξ with rfl | hξ
  · exact le_rfl
  · exact (h.2 ξ hξ).le

private theorem mem_val_node {μ : Ordinal.{0}} {φ : ZFFormula} {t : Tm Ordinal.{0}}
    {x : ZFSet.{0}} : x ∈ (node μ φ t).val ↔
      x ∈ lStage μ ∧ Realize {z | z ∈ lStage μ} φ (envCons x t.env) := by
  simp only [val, den, ZFSet.mem_sep]

private theorem den_mem {t : Tm Ordinal.{0}} (h : t.Valid) {ν : Ordinal.{0}} (h0 : 0 < ν)
    (hν : ∀ ξ ∈ t.ords, ξ < ν) : t.val ∈ lStage ν ∧ ∀ i, t.env i ∈ lStage ν := by
  have he : ∅ ∈ lStage ν := lStage_mono (succ_le_of_lt h0) (empty_mem_lStage_succ 0)
  induction t generalizing ν with
  | nil => exact ⟨he, fun _ ↦ he⟩
  | cons a b ha hb =>
    have h1 := ha h.1 h0 (fun ξ hξ ↦ hν ξ (Finset.mem_union_left _ hξ)) he
    have h2 := hb h.2 h0 (fun ξ hξ ↦ hν ξ (Finset.mem_union_right _ hξ)) he
    exact ⟨he, fun i ↦ by cases i with
      | zero => exact h1.1
      | succ i => exact h2.2 i⟩
  | mix a b ha hb =>
    have h1 := ha h.1 h0 (fun ξ hξ ↦ hν ξ (Finset.mem_union_left _ hξ)) he
    have h2 := hb h.2 h0 (fun ξ hξ ↦ hν ξ (Finset.mem_union_right _ hξ)) he
    refine ⟨he, fun i ↦ ?_⟩
    simp only [env, den] at h1 h2 ⊢
    split_ifs
    · exact h1.2 _
    · exact h2.2 _
  | node μ φ t ih =>
    refine ⟨?_, fun _ ↦ he⟩
    have hμ : μ < ν := hν μ (Finset.mem_insert_self _ _)
    refine lStage_mono (succ_le_of_lt hμ) ?_
    rcases eq_zero_or_pos μ with rfl | hμ0
    · have : (node 0 φ t).val = ∅ := by
        refine (ZFSet.eq_empty _).mpr fun x hx ↦ ?_
        have := (mem_val_node.mp hx).1
        rw [lStage_zero] at this
        exact ZFSet.notMem_empty _ this
      rw [this]
      exact empty_mem_lStage_succ 0
    · have h1 := (ih h.1 hμ0 h.2 (lStage_mono (succ_le_of_lt hμ0) (empty_mem_lStage_succ 0))).2
      rw [lStage_succ]
      refine mem_defPowerset_of_list (fun x hx ↦ (mem_val_node.mp hx).1) φ
        ((List.range φ.freeBound).map t.env) (fun p hp ↦ ?_) fun x hx ↦ ?_
      · obtain ⟨i, -, rfl⟩ := List.mem_map.mp hp
        exact h1 i
      · rw [mem_val_node, and_iff_right hx]
        refine realize_congr fun i hi ↦ ?_
        cases i with
        | zero => rfl
        | succ i =>
          have : i < φ.freeBound := by omega
          simp [envOfList, List.getD, this]

private theorem val_empty {t : Tm Ordinal.{0}} (h : ¬ t.IsNode) : t.val = ∅ := by
  cases t with
  | node μ φ t => exact (h trivial).elim
  | _ => rfl

private theorem exists_env {ν : Ordinal.{0}} (N : ℕ) (f : ℕ → ZFSet.{0})
    (h : ∀ i, ∃ w : Tm Ordinal.{0}, w.Valid ∧ (∀ ξ ∈ w.ords, ξ < ν) ∧ w.val = f i) :
    ∃ t : Tm Ordinal.{0}, t.Valid ∧ (∀ ξ ∈ t.ords, ξ < ν) ∧ ∀ i < N, t.env i = f i := by
  induction N generalizing f with
  | zero => exact ⟨nil, trivial, fun _ h ↦ (Finset.notMem_empty _ h).elim, fun _ h ↦
      (Nat.not_lt_zero _ h).elim⟩
  | succ N ih =>
    obtain ⟨t, h1, h2, h3⟩ := ih (fun i ↦ f (i + 1)) fun i ↦ h (i + 1)
    obtain ⟨w, h4, h5, h6⟩ := h 0
    refine ⟨cons w t, ⟨h4, h1⟩, fun ξ hξ ↦ ?_, fun i hi ↦ ?_⟩
    · exact (Finset.mem_union.mp hξ).elim (h5 ξ) (h2 ξ)
    · cases i with
      | zero => exact h6
      | succ i => exact h3 i (by omega)

private theorem exists_node {ν : Ordinal.{0}} {x : ZFSet.{0}} (hx : x ∈ lStage ν) :
    ∃ w : Tm Ordinal.{0}, w.IsNode ∧ w.Valid ∧ (∀ ξ ∈ w.ords, ξ < ν) ∧ w.val = x := by
  induction ν using WellFoundedLT.induction generalizing x with
  | ind ν ih =>
    by_cases h0 : ν = 0
    · rw [h0, lStage_zero] at hx
      exact (ZFSet.notMem_empty _ hx).elim
    by_cases hs : ∀ μ, ν ≠ succ μ
    · obtain ⟨μ, hμ, hx⟩ := (mem_lStage_limit h0 hs).mp hx
      obtain ⟨w, h1, h2, h3, h4⟩ := ih μ hμ hx
      exact ⟨w, h1, h2, fun ξ hξ ↦ (h3 ξ hξ).trans hμ, h4⟩
    · push Not at hs
      obtain ⟨μ, rfl⟩ := hs
      rw [lStage_succ, mem_defPowerset] at hx
      obtain ⟨hsub, φ, s, hs, hx⟩ := hx
      obtain ⟨t, h1, h2, h3⟩ := exists_env (ν := μ) φ.freeBound (envOfFinSeq s) fun i ↦ by
        have hi : envOfFinSeq s i ∈ lStage μ ∨ envOfFinSeq s i = ∅ := by
          obtain ⟨n, -, hf⟩ := mem_finSeqs.mp hs
          unfold envOfFinSeq
          split_ifs with h
          · exact Or.inl (apply_mem_codomain hf (dom_eq_of_isFunc hf ▸ h))
          · exact Or.inr rfl
        rcases hi with hi | hi
        · obtain ⟨w, -, h⟩ := ih μ (lt_succ μ) hi
          exact ⟨w, h⟩
        · exact ⟨nil, trivial, fun _ h ↦ (Finset.notMem_empty _ h).elim, hi.symm⟩
      refine ⟨node μ φ t, trivial, ⟨h1, h2⟩, fun ξ hξ ↦ lt_succ_of_le (ords_node_le ⟨h1, h2⟩ ξ hξ),
        ZFSet.ext fun x ↦ ?_⟩
      rw [mem_val_node]
      refine ⟨fun h ↦ (hx x h.1).mpr ((realize_congr fun i hi ↦ ?_).mp h.2),
        fun h ↦ ⟨hsub h, (realize_congr fun i hi ↦ ?_).mpr ((hx x (hsub h)).mp h)⟩⟩
      all_goals
        cases i with
        | zero => rfl
        | succ i => exact h3 i (by omega)

end Tm

end Terms

/-! ### Truth in the collapse -/

section Truth

open Tm

/-- Truth of a formula in a level, at the assignment given by a term. -/
private def Truth (ν : Ordinal.{0}) (φ : ZFFormula) (t : Tm Ordinal.{0}) : Prop :=
  Realize {z | z ∈ lStage ν} φ t.env

/-- Quantifier depth. -/
private def qd : ZFFormula → ℕ
  | .mem _ _ => 0
  | .eq _ _ => 0
  | .not φ => qd φ
  | .and φ ψ => max (qd φ) (qd ψ)
  | .ex φ => qd φ + 1

/-- `G` is the set of ordinals of a term for a witness. -/
private def Wit (ν : Ordinal.{0}) (φ : ZFFormula) (t : Tm Ordinal.{0}) (G : Finset Ordinal.{0}) :
    Prop :=
  (t.Valid ∧ ∀ ξ ∈ t.ords, ξ < ν) ∧ ∃ w : Tm Ordinal.{0}, w.IsNode ∧ w.Valid ∧
    (∀ ξ ∈ w.ords, ξ < ν) ∧ w.ords = G ∧ Truth ν φ (cons w t)

private theorem truth_ex {ν : Ordinal.{0}} {φ : ZFFormula} {t : Tm Ordinal.{0}} (h : t.Valid)
    (ht : ∀ ξ ∈ t.ords, ξ < ν) : Truth ν (.ex φ) t ↔ ∃ G, Wit ν φ t G := by
  constructor
  · rintro ⟨x, hx, hφ⟩
    obtain ⟨w, h1, h2, h3, rfl⟩ := exists_node hx
    exact ⟨_, ⟨h, ht⟩, w, h1, h2, h3, rfl, hφ⟩
  · rintro ⟨_, -, w, h1, h2, h3, -, hφ⟩
    refine ⟨w.val, ?_, hφ⟩
    cases w with
    | node μ ψ u =>
      exact (den_mem h2 (zero_le.trans_lt (h3 μ (Finset.mem_insert_self _ _))) h3).1
    | _ => exact h1.elim

/-- A definition over `L_μ` of the set named by a term. -/
private def rep (μ : Ordinal.{0}) : Tm Ordinal.{0} → ZFFormula × Tm Ordinal.{0}
  | node α φ t => by
    classical exact if α = μ then (φ, t) else (.mem 0 1, cons (node α φ t) nil)
  | _ => (.not (.eq 0 0), nil)

private theorem rep_spec {μ : Ordinal.{0}} {a : Tm Ordinal.{0}} (h : a.Valid)
    (ha : ∀ ξ ∈ a.ords, ξ ≤ μ) :
    (rep μ a).2.Valid ∧ (∀ ξ ∈ (rep μ a).2.ords, ξ < μ) ∧ (rep μ a).2.ords ⊆ a.ords ∧
      a.val ⊆ lStage μ ∧ ∀ x ∈ lStage μ, x ∈ a.val ↔
        Realize {z | z ∈ lStage μ} (rep μ a).1 (envCons x (rep μ a).2.env) := by
  cases a with
  | node α φ t =>
    simp only [rep]
    split_ifs with hα
    · subst hα
      refine ⟨h.1, h.2, Finset.subset_insert _ _, fun x hx ↦ (mem_val_node.mp hx).1,
        fun x hx ↦ ?_⟩
      rw [mem_val_node, and_iff_right hx]
    · have hlt : α < μ := (ha α (Finset.mem_insert_self _ _)).lt_of_ne hα
      refine ⟨⟨h, trivial⟩, fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_, fun x hx ↦
        lStage_mono hlt.le (mem_val_node.mp hx).1, fun x hx ↦ Iff.rfl⟩
      · exact (ords_node_le h ξ ((Finset.mem_union.mp hξ).resolve_right
          (Finset.notMem_empty _))).trans_lt hlt
      · exact (Finset.mem_union.mp hξ).resolve_right (Finset.notMem_empty _)
  | _ =>
    exact ⟨trivial, fun _ h ↦ (Finset.notMem_empty _ h).elim, Finset.empty_subset _,
      ZFSet.empty_subset _, fun x hx ↦ iff_of_false (ZFSet.notMem_empty _) fun h ↦ h rfl⟩

private theorem rep_map {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}} (hπ : InjOn π A)
    {μ : Ordinal.{0}} (hμ : μ ∈ A) {a : Tm Ordinal.{0}} (ha : (a.ords : Set Ordinal.{0}) ⊆ A) :
    rep (π μ) (a.map π) = ((rep μ a).1, (rep μ a).2.map π) := by
  cases a with
  | node α φ t =>
    have hα : α ∈ A := ha (Finset.mem_insert_self _ _)
    simp only [rep, Tm.map, hπ.eq_iff hα hμ]
    split_ifs <;> rfl
  | _ => rfl

private def left : ℕ → ℕ
  | 0 => 0
  | i + 1 => 2 * i + 1

private def right : ℕ → ℕ
  | 0 => 0
  | i + 1 => 2 * i + 2

/-- Equality of two defined sets. -/
private def eqF (φ ψ : ZFFormula) : ZFFormula :=
  .all (.iff (φ.reindex left) (ψ.reindex right))

/-- Membership between two defined sets. -/
private def memF (φ ψ : ZFFormula) : ZFFormula :=
  .ex (.and (ψ.reindex right) (.all (.iff (.mem 0 1) (φ.reindex (fun i ↦ match i with
    | 0 => 0
    | i + 1 => 2 * i + 2)))))

private theorem env_left (x : ZFSet.{0}) (s t : Tm Ordinal.{0}) :
    envCons x (mix s t).env ∘ left = envCons x s.env := by
  funext i
  cases i with
  | zero => rfl
  | succ i =>
    change (if (2 * i) % 2 = 0 then s.env (2 * i / 2) else t.env (2 * i / 2)) = s.env i
    rw [ite_eq_left (by omega), show 2 * i / 2 = i by omega]

private theorem env_right (x : ZFSet.{0}) (s t : Tm Ordinal.{0}) :
    envCons x (mix s t).env ∘ right = envCons x t.env := by
  funext i
  cases i with
  | zero => rfl
  | succ i =>
    change (if (2 * i + 1) % 2 = 0 then s.env ((2 * i + 1) / 2) else t.env ((2 * i + 1) / 2)) =
      t.env i
    rw [ite_eq_right (by omega), show (2 * i + 1) / 2 = i by omega]

private theorem atoms {μ : Ordinal.{0}} {a b : Tm Ordinal.{0}} (ha : a.Valid) (hb : b.Valid)
    (hμa : ∀ ξ ∈ a.ords, ξ ≤ μ) (hμb : ∀ ξ ∈ b.ords, ξ ≤ μ) :
    (a.val = b.val ↔ Truth μ (eqF (rep μ a).1 (rep μ b).1) (mix (rep μ a).2 (rep μ b).2)) ∧
    (a.val ∈ b.val ↔ Truth μ (memF (rep μ a).1 (rep μ b).1) (mix (rep μ a).2 (rep μ b).2)) := by
  obtain ⟨-, -, -, ha1, ha2⟩ := rep_spec ha hμa
  obtain ⟨-, -, -, hb1, hb2⟩ := rep_spec hb hμb
  constructor
  · simp only [Truth, eqF, realize_all, realize_iff, realize_reindex, env_left, env_right]
    refine ⟨fun h x hx ↦ ?_, fun h ↦ ZFSet.ext fun x ↦ ?_⟩
    · rw [← ha2 x hx, ← hb2 x hx, h]
    · refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
      · exact (hb2 x (ha1 hx)).mpr ((h x (ha1 hx)).mp ((ha2 x (ha1 hx)).mp hx))
      · exact (ha2 x (hb1 hx)).mpr ((h x (hb1 hx)).mpr ((hb2 x (hb1 hx)).mp hx))
  · have hen (x y : ZFSet.{0}) : (envCons x (envCons y (mix (rep μ a).2 (rep μ b).2).env) ∘
        fun i ↦ match i with
          | 0 => 0
          | i + 1 => 2 * i + 2) = envCons x (rep μ a).2.env := by
      rw [← env_left x (rep μ a).2 (rep μ b).2]
      funext i
      cases i <;> rfl
    simp only [Truth, memF, realize_ex, realize_and, realize_all, realize_iff, realize_reindex,
      env_right, hen, realize_mem, envCons_zero, envCons_succ]
    refine ⟨fun h ↦ ⟨a.val, hb1 h, (hb2 _ (hb1 h)).mp h, fun x hx ↦ ha2 x hx⟩, ?_⟩
    rintro ⟨y, hy, h1, h2⟩
    obtain rfl : y = a.val := ZFSet.ext fun x ↦
      ⟨fun hx ↦ have hxμ := isTransitive_lStage μ y hy hx
        (ha2 x hxμ).mpr ((h2 x hxμ).mp hx), fun hx ↦ (h2 x (ha1 hx)).mpr ((ha2 x (ha1 hx)).mp hx)⟩
    exact (hb2 _ hy).mpr h1

variable {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}} {β : Ordinal.{0}}

/-- The collapse preserves the truth of a formula in a level. -/
private def Transfers (π : Ordinal.{0} → Ordinal.{0}) (A : Set Ordinal.{0}) (ν : Ordinal.{0})
    (φ : ZFFormula) : Prop :=
  ∀ t : Tm Ordinal.{0}, t.Valid → (t.ords : Set Ordinal.{0}) ⊆ A → (∀ ξ ∈ t.ords, ξ < ν) →
    (Truth ν φ t ↔ Truth (π ν) φ (t.map π))

private theorem Tm.pull (hπ : StrictMonoOn π A) {w : Tm Ordinal.{0}} (h : w.Valid)
    (hw : (w.ords : Set Ordinal.{0}) ⊆ π '' A) :
    ∃ u : Tm Ordinal.{0}, u.Valid ∧ (u.ords : Set Ordinal.{0}) ⊆ A ∧ u.map π = w := by
  let ρ := Function.invFunOn π A
  have hρ (x : Ordinal.{0}) (hx : x ∈ π '' A) : ρ x ∈ A ∧ π (ρ x) = x :=
    ⟨Function.invFunOn_mem hx, Function.invFunOn_eq hx⟩
  have hm : StrictMonoOn ρ (π '' A) := fun x hx y hy hxy ↦ by
    rwa [← hπ.lt_iff_lt (hρ x hx).1 (hρ y hy).1, (hρ x hx).2, (hρ y hy).2]
  refine ⟨w.map ρ, valid_map hm hw h, fun ξ hξ ↦ ?_, ?_⟩
  · rw [ords_map, Finset.coe_image] at hξ
    obtain ⟨x, hx, rfl⟩ := hξ
    exact (hρ x (hw hx)).1
  · rw [map_map]
    exact (map_congr (g := id) fun ξ hξ ↦ (hρ ξ (hw hξ)).2).trans (map_id' w)

private theorem Tm.map_lt (hπ : StrictMonoOn π A) {ν : Ordinal.{0}} (hν : ν ∈ A)
    {t : Tm Ordinal.{0}} (ht : (t.ords : Set Ordinal.{0}) ⊆ A) :
    (∀ ξ ∈ (t.map π).ords, ξ < π ν) ↔ ∀ ξ ∈ t.ords, ξ < ν := by
  rw [ords_map]
  simp only [Finset.mem_image, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]
  exact forall₂_congr fun ξ hξ ↦ hπ.lt_iff_lt (ht hξ) hν

/-- Witnesses in the collapse. -/
private theorem wit_iff (hc : Collapses π A β) {ν : Ordinal.{0}} (hν : ν ∈ A) {φ : ZFFormula}
    (hφ : Transfers π A ν φ) {t : Tm Ordinal.{0}} (ht : t.Valid)
    (htA : (t.ords : Set Ordinal.{0}) ⊆ A) :
    (∀ G : Finset Ordinal.{0}, (G : Set Ordinal.{0}) ⊆ A →
      (Wit ν φ t G ↔ Wit (π ν) φ (t.map π) (G.image π))) ∧
    ∀ G' : Finset Ordinal.{0}, Wit (π ν) φ (t.map π) G' → (G' : Set Ordinal.{0}) ⊆ π '' A := by
  have h2 (G' : Finset Ordinal.{0}) (h : Wit (π ν) φ (t.map π) G') :
      (G' : Set Ordinal.{0}) ⊆ π '' A := by
    obtain ⟨-, w, -, -, h3, rfl, -⟩ := h
    intro ξ hξ
    rw [hc.2]
    exact (h3 ξ hξ).trans (hc.2.le (mem_image_of_mem π hν))
  refine ⟨fun G hG ↦ ⟨?_, fun h ↦ ?_⟩, h2⟩
  · rintro ⟨⟨-, h1⟩, w, h3, h4, h5, rfl, h6⟩
    refine ⟨⟨valid_map hc.1 htA ht, (Tm.map_lt hc.1 hν htA).mpr h1⟩, w.map π,
      (isNode_map π w).mpr h3, valid_map hc.1 hG h4, (Tm.map_lt hc.1 hν hG).mpr h5, ords_map π w,
      (hφ (cons w t) ⟨h4, ht⟩ ?_ ?_).mp h6⟩
    · rw [ords, Finset.coe_union]
      exact union_subset hG htA
    · exact fun ξ hξ ↦ (Finset.mem_union.mp hξ).elim (h5 ξ) (h1 ξ)
  · have hsub := h2 _ h
    obtain ⟨⟨-, h1⟩, w, h3, h4, h5, h6, h7⟩ := h
    obtain ⟨u, hu1, hu2, rfl⟩ := Tm.pull hc.1 h4 (h6 ▸ hsub)
    have h1 := (Tm.map_lt hc.1 hν htA).mp h1
    have h5 := (Tm.map_lt hc.1 hν hu2).mp h5
    rw [ords_map] at h6
    have h6 : u.ords = G := Finset.coe_injective ((hc.1.injOn.image_eq_image_iff hu2 hG).mp (by
      rw [← Finset.coe_image, ← Finset.coe_image, h6]))
    refine ⟨⟨ht, h1⟩, u, (isNode_map π u).mp h3, hu1, h5, h6,
      (hφ (cons u t) ⟨hu1, ht⟩ ?_ ?_).mpr h7⟩
    · rw [ords, Finset.coe_union]
      exact union_subset hu2 htA
    · exact fun ξ hξ ↦ (Finset.mem_union.mp hξ).elim (h5 ξ) (h1 ξ)

private theorem transfers_atoms (hc : Collapses π A β) {ν : Ordinal.{0}}
    (hlow : ∀ μ ∈ A, μ < ν → ∀ φ, Transfers π A μ φ) {a b : Tm Ordinal.{0}}
    (ha : a.Valid) (hb : b.Valid) (haA : (a.ords : Set Ordinal.{0}) ⊆ A)
    (hbA : (b.ords : Set Ordinal.{0}) ⊆ A) (haν : ∀ ξ ∈ a.ords, ξ < ν)
    (hbν : ∀ ξ ∈ b.ords, ξ < ν) :
    (a.val = b.val ↔ (a.map π).val = (b.map π).val) ∧
      (a.val ∈ b.val ↔ (a.map π).val ∈ (b.map π).val) := by
  rcases (a.ords ∪ b.ords).eq_empty_or_nonempty with h0 | h0
  · have key (t : Tm Ordinal.{0}) (ht : t.ords ⊆ a.ords ∪ b.ords) :
        t.val = ∅ ∧ (t.map π).val = ∅ := by
      have hn : ¬ t.IsNode := fun h ↦ by
        cases t with
        | node μ φ t =>
          have := ht (Finset.mem_insert_self μ t.ords)
          rw [h0] at this
          exact Finset.notMem_empty _ this
        | _ => exact h
      exact ⟨val_empty hn, val_empty (mt (isNode_map π t).mp hn)⟩
    have h1 := key a Finset.subset_union_left
    have h2 := key b Finset.subset_union_right
    rw [h1.1, h1.2, h2.1, h2.2]
    exact ⟨Iff.rfl, Iff.rfl⟩
  · let μ := (a.ords ∪ b.ords).max' h0
    have hmem : μ ∈ a.ords ∪ b.ords := Finset.max'_mem _ h0
    have hμA : μ ∈ A := (Finset.mem_union.mp hmem).elim (fun h ↦ haA h) (fun h ↦ hbA h)
    have hμν : μ < ν := (Finset.mem_union.mp hmem).elim (haν μ) (hbν μ)
    have ha1 (ξ : Ordinal.{0}) (h : ξ ∈ a.ords) : ξ ≤ μ :=
      Finset.le_max' _ _ (Finset.mem_union_left _ h)
    have hb1 (ξ : Ordinal.{0}) (h : ξ ∈ b.ords) : ξ ≤ μ :=
      Finset.le_max' _ _ (Finset.mem_union_right _ h)
    have hmap (t : Tm Ordinal.{0}) (ht : (t.ords : Set Ordinal.{0}) ⊆ A)
        (h : ∀ ξ ∈ t.ords, ξ ≤ μ) : ∀ ξ ∈ (t.map π).ords, ξ ≤ π μ := fun ξ hξ ↦ by
      rw [ords_map, Finset.mem_image] at hξ
      obtain ⟨ζ, hζ, rfl⟩ := hξ
      exact (hc.1.le_iff_le (ht hζ) hμA).mpr (h ζ hζ)
    have h1 := atoms ha hb ha1 hb1
    have h2 := atoms (valid_map hc.1 haA ha) (valid_map hc.1 hbA hb) (hmap a haA ha1)
      (hmap b hbA hb1)
    rw [rep_map hc.1.injOn hμA haA, rep_map hc.1.injOn hμA hbA] at h2
    obtain ⟨hr1, hr2, hr3, -⟩ := rep_spec ha ha1
    obtain ⟨hs1, hs2, hs3, -⟩ := rep_spec hb hb1
    have ht (φ : ZFFormula) := hlow μ hμA hμν φ (mix (rep μ a).2 (rep μ b).2) ⟨hr1, hs1⟩ (by
      rw [ords, Finset.coe_union]
      exact union_subset ((Finset.coe_subset.mpr hr3).trans haA)
        ((Finset.coe_subset.mpr hs3).trans hbA)) fun ξ hξ ↦
          (Finset.mem_union.mp hξ).elim (hr2 ξ) (hs2 ξ)
    exact ⟨h1.1.trans ((ht _).trans h2.1.symm), h1.2.trans ((ht _).trans h2.2.symm)⟩

private theorem transfers (hc : Collapses π A β) {ν : Ordinal.{0}} (hν : ν ∈ A)
    (hlow : ∀ μ ∈ A, μ < ν → ∀ φ, Transfers π A μ φ) (φ : ZFFormula)
    (hw : ∀ ψ, qd ψ < qd φ → ∀ t : Tm Ordinal.{0}, (t.ords : Set Ordinal.{0}) ⊆ A →
      (∃ G, Wit ν ψ t G) → ∃ G : Finset Ordinal.{0}, (G : Set Ordinal.{0}) ⊆ A ∧ Wit ν ψ t G) :
    Transfers π A ν φ := by
  induction φ with
  | mem i j =>
    intro t ht htA htν
    have hsub (i : ℕ) := (Finset.coe_subset.mpr (ords_comp t i)).trans htA
    simp only [Truth, realize_mem, env_eq, comp_map]
    exact (transfers_atoms hc hlow (valid_comp ht i) (valid_comp ht j) (hsub i) (hsub j)
      (fun ξ hξ ↦ htν ξ (ords_comp t i hξ)) fun ξ hξ ↦ htν ξ (ords_comp t j hξ)).2
  | eq i j =>
    intro t ht htA htν
    have hsub (i : ℕ) := (Finset.coe_subset.mpr (ords_comp t i)).trans htA
    simp only [Truth, realize_eq, env_eq, comp_map]
    exact (transfers_atoms hc hlow (valid_comp ht i) (valid_comp ht j) (hsub i) (hsub j)
      (fun ξ hξ ↦ htν ξ (ords_comp t i hξ)) fun ξ hξ ↦ htν ξ (ords_comp t j hξ)).1
  | not φ ih => exact fun t h1 h2 h3 ↦ not_congr (ih hw t h1 h2 h3)
  | and φ ψ ih1 ih2 =>
    exact fun t h1 h2 h3 ↦ and_congr
      (ih1 (fun θ h ↦ hw θ (h.trans_le (le_max_left _ _))) t h1 h2 h3)
      (ih2 (fun θ h ↦ hw θ (h.trans_le (le_max_right _ _))) t h1 h2 h3)
  | ex φ ih =>
    intro t ht htA htν
    have h := wit_iff hc hν (ih fun θ h ↦ hw θ (h.trans (Nat.lt_succ_self _))) ht htA
    rw [truth_ex ht htν, truth_ex (valid_map hc.1 htA ht) ((Tm.map_lt hc.1 hν htA).mpr htν)]
    constructor
    · intro hG
      obtain ⟨G, hGA, hG⟩ := hw φ (Nat.lt_succ_self _) t htA hG
      exact ⟨_, (h.1 G hGA).mp hG⟩
    · rintro ⟨G', hG'⟩
      obtain ⟨G, hGA, rfl⟩ := Finset.subset_set_image_iff.mp (h.2 G' hG')
      exact ⟨G, (h.1 G hGA).mpr hG'⟩

end Truth

/-! ### Least finite sets -/

section Colex

private theorem val_eq (s t : Finset Ordinal.{0}) : s.val = (s ∩ t).val + (s \ t).val := by
  refine Multiset.ext.mpr fun a ↦ ?_
  rw [Multiset.count_add, Multiset.count_eq_of_nodup s.nodup,
    Multiset.count_eq_of_nodup (s ∩ t).nodup, Multiset.count_eq_of_nodup (s \ t).nodup]
  by_cases h1 : a ∈ s <;> by_cases h2 : a ∈ t <;> simp [h1, h2, -Finset.sdiff_val]

private instance : WellFoundedLT (Colex (Finset Ordinal.{0})) := by
  refine Subrelation.wf (r := InvImage Multiset.IsDershowitzMannaLT
    fun s : Colex (Finset Ordinal.{0}) ↦ (ofColex s).val) (fun {s t} h ↦ ?_)
    (InvImage.wf _ Multiset.wellFounded_isDershowitzMannaLT)
  have h1 := h.le
  rw [Finset.Colex.le_def] at h1
  refine ⟨(ofColex s ∩ ofColex t).val, (ofColex s \ ofColex t).val,
    (ofColex t \ ofColex s).val, fun h0 ↦ h.ne ?_, val_eq _ _, ?_, fun y hy ↦ ?_⟩
  · have h0 : ofColex t \ ofColex s = ∅ := Finset.val_eq_zero.mp h0
    have hts : ofColex t ⊆ ofColex s := Finset.sdiff_eq_empty_iff_subset.mp h0
    refine ofColex.injective (Finset.Subset.antisymm (fun x hx ↦ ?_) hts)
    by_contra hn
    obtain ⟨b, hb, hb', -⟩ := h1 hx hn
    exact hb' (hts hb)
  · rw [Finset.inter_comm]
    exact val_eq _ _
  · have hy : y ∈ ofColex s \ ofColex t := hy
    obtain ⟨b, hb, hb', hle⟩ := h1 (Finset.mem_sdiff.mp hy).1 (Finset.mem_sdiff.mp hy).2
    refine ⟨b, Finset.mem_sdiff.mpr ⟨hb, hb'⟩, hle.lt_of_ne ?_⟩
    rintro rfl
    exact hb' (Finset.mem_sdiff.mp hy).1

variable {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}}

private theorem colex_image_le (hπ : StrictMonoOn π A) {s t : Finset Ordinal.{0}}
    (hs : (s : Set Ordinal.{0}) ⊆ A) (ht : (t : Set Ordinal.{0}) ⊆ A)
    (h : toColex s ≤ toColex t) : toColex (s.image π) ≤ toColex (t.image π) := by
  rw [Finset.Colex.toColex_le_toColex] at h ⊢
  intro x hx hn
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨b, hb, hb', hab⟩ := h ha fun h ↦ hn (Finset.mem_image_of_mem π h)
  refine ⟨π b, Finset.mem_image_of_mem π hb, fun h ↦ hb' ?_,
    (hπ.le_iff_le (hs ha) (ht hb)).mpr hab⟩
  obtain ⟨c, hc, he⟩ := Finset.mem_image.mp h
  exact hπ.injOn (hs hc) (ht hb) he ▸ hc

private theorem image_inj (hπ : InjOn π A) {s t : Finset Ordinal.{0}}
    (hs : (s : Set Ordinal.{0}) ⊆ A) (ht : (t : Set Ordinal.{0}) ⊆ A)
    (h : s.image π = t.image π) : s = t :=
  Finset.coe_injective ((hπ.image_eq_image_iff hs ht).mp (by
    rw [← Finset.coe_image, ← Finset.coe_image, h]))

/-- The least finite set with a property, or the empty set. -/
private def leastSet (P : Finset Ordinal.{0} → Prop) : Finset Ordinal.{0} := by
  classical
  exact if h : ∃ G, P G then
    ofColex (wellFounded_lt.min {c : Colex (Finset Ordinal.{0}) | P (ofColex c)}
      ⟨toColex h.choose, h.choose_spec⟩) else ∅

variable {P P' : Finset Ordinal.{0} → Prop}

private theorem leastSet_mem (h : ∃ G, P G) : P (leastSet P) := by
  rw [leastSet, dite_eq_left h]
  exact wellFounded_lt.min_mem {c : Colex (Finset Ordinal.{0}) | P (ofColex c)} _

private theorem leastSet_le {G : Finset Ordinal.{0}} (h : P G) :
    toColex (leastSet P) ≤ toColex G := by
  rw [leastSet, dite_eq_left ⟨G, h⟩]
  exact le_of_not_gt (wellFounded_lt.not_lt_min {c : Colex (Finset Ordinal.{0}) | P (ofColex c)}
    (show toColex G ∈ {c : Colex (Finset Ordinal.{0}) | P (ofColex c)} from h))

private theorem leastSet_image (hπ : StrictMonoOn π A)
    (hA : (leastSet P : Set Ordinal.{0}) ⊆ A)
    (h1 : ∀ G : Finset Ordinal.{0}, (G : Set Ordinal.{0}) ⊆ A → (P G ↔ P' (G.image π)))
    (h2 : ∀ G : Finset Ordinal.{0}, P' G → (G : Set Ordinal.{0}) ⊆ π '' A) :
    leastSet P' = (leastSet P).image π := by
  by_cases h : ∃ G, P G
  · have h3 := (h1 _ hA).mp (leastSet_mem h)
    refine toColex.injective (le_antisymm (leastSet_le h3) ?_)
    have h4 := leastSet_mem ⟨_, h3⟩
    obtain ⟨G, hG, he⟩ := Finset.subset_set_image_iff.mp (h2 _ h4)
    rw [← he] at h4 ⊢
    exact colex_image_le hπ hA hG (leastSet_le ((h1 G hG).mpr h4))
  · have h' : ¬ ∃ G, P' G := fun ⟨G', hG'⟩ ↦ by
      obtain ⟨G, hG, rfl⟩ := Finset.subset_set_image_iff.mp (h2 _ hG')
      exact h ⟨G, (h1 G hG).mpr hG'⟩
    rw [leastSet, leastSet, dite_eq_right h, dite_eq_right h', Finset.image_empty]

end Colex

/-! ### Instructions -/

section Instructions

/-- The part of an instruction after its level. -/
private inductive Body (O : Type*) : Type _
  /-- The next level. -/
  | succ
  /-- Ordinals below `a` with which the closure of `F` meets `[η, b)`. -/
  | low (a b η : O) (F : List O)
  /-- The strict supremum below `b` of the closure of `F` and the ordinals below `a`. -/
  | sup (a b : O) (F : List O)
  /-- The ordinals of a term for a witness to an existential formula. -/
  | ex (φ : ZFFormula) (t : Tm O)

deriving instance Countable for Body

namespace Body

variable {O P Q : Type*}

private def map (f : O → P) : Body O → Body P
  | succ => succ
  | low a b η F => low (f a) (f b) (f η) (F.map f)
  | sup a b F => sup (f a) (f b) (F.map f)
  | ex φ t => ex φ (t.map f)

/-- Instructions of smaller depth come first in a level. -/
private def depth : Body O → ℕ
  | succ => 0
  | low _ _ _ _ => 1
  | sup _ _ _ => 2
  | ex φ _ => qd φ + 3

private def ords : Body Ordinal.{0} → Finset Ordinal.{0}
  | succ => ∅
  | low a b η F => insert a (insert b (insert η F.toFinset))
  | sup a b F => insert a (insert b F.toFinset)
  | ex _ t => t.ords

private theorem map_map (f : O → P) (g : P → Q) (t : Body O) :
    (t.map f).map g = t.map (g ∘ f) := by
  cases t <;> simp only [map, List.map_map, Tm.map_map, Function.comp_apply]

private theorem map_id' (t : Body O) : t.map id = t := by
  cases t <;> simp only [map, List.map_id, Tm.map_id', id]

private theorem depth_map (f : O → P) (t : Body O) : (t.map f).depth = t.depth := by
  cases t <;> rfl

private theorem ords_map (f : Ordinal.{0} → Ordinal.{0}) (t : Body Ordinal.{0}) :
    (t.map f).ords = t.ords.image f := by
  cases t <;> simp only [map, ords, Tm.ords_map, Finset.image_insert, Finset.image_empty,
    List.toFinset_map]

private theorem map_congr {f g : Ordinal.{0} → O} {t : Body Ordinal.{0}}
    (h : ∀ ξ ∈ t.ords, f ξ = g ξ) : t.map f = t.map g := by
  cases t with
  | succ => rfl
  | low a b η F =>
    simp only [ords, Finset.mem_insert, List.mem_toFinset] at h
    simp only [map, h a (by simp), h b (by simp), h η (by simp),
      List.map_congr_left fun x hx ↦ h x (Or.inr (Or.inr (Or.inr hx)))]
  | sup a b F =>
    simp only [ords, Finset.mem_insert, List.mem_toFinset] at h
    simp only [map, h a (by simp), h b (by simp),
      List.map_congr_left fun x hx ↦ h x (Or.inr (Or.inr hx))]
  | ex φ t => simp only [map, Tm.map_congr h]

private theorem map_inj {f : Ordinal.{0} → O} {A : Set Ordinal.{0}} (hf : InjOn f A)
    {t u : Body Ordinal.{0}} (ht : (t.ords : Set Ordinal.{0}) ⊆ A)
    (hu : (u.ords : Set Ordinal.{0}) ⊆ A) (h : t.map f = u.map f) : t = u := by
  have key (t : Body Ordinal.{0}) (ht : (t.ords : Set Ordinal.{0}) ⊆ A) :
      (t.map f).map (Function.invFunOn f A) = t := by
    rw [map_map]
    exact (map_congr (g := id) fun ξ hξ ↦ hf.leftInvOn_invFunOn (ht hξ)).trans (map_id' t)
  rw [← key t ht, h, key u hu]

end Body

/-- An instruction, whose ordinals are at most its level. -/
private structure Ins : Type 1 where
  /-- The level. -/
  lvl : Ordinal.{0}
  /-- The rest of the instruction. -/
  body : Body Ordinal.{0}
  le : ∀ ξ ∈ body.ords, ξ ≤ lvl

namespace Ins

private theorem ext' {i j : Ins} (h : i.lvl = j.lvl) (h' : i.body = j.body) : i = j := by
  cases i
  cases j
  cases h
  cases h'
  rfl

private def ords (i : Ins) : Finset Ordinal.{0} := insert i.lvl i.body.ords

private theorem ords_le (i : Ins) : ∀ ξ ∈ i.ords, ξ ≤ i.lvl := fun ξ hξ ↦ by
  rcases Finset.mem_insert.mp hξ with rfl | hξ
  · exact le_rfl
  · exact i.le ξ hξ

/-- The position of an element in a finite set. -/
private def idx (S : Finset Ordinal.{0}) (ξ : Ordinal.{0}) : ℕ := (S.filter (· < ξ)).card

private theorem idx_strictMonoOn (S : Finset Ordinal.{0}) : StrictMonoOn (idx S) S :=
  fun x hx y _ hxy ↦ Finset.card_lt_card ⟨fun z hz ↦ by
    rw [Finset.mem_filter] at hz ⊢
    exact ⟨hz.1, hz.2.trans hxy⟩, fun h ↦
      (Finset.mem_filter.mp (h (Finset.mem_filter.mpr ⟨hx, hxy⟩))).2.false⟩

private theorem idx_image {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}}
    (hπ : StrictMonoOn π A) {S : Finset Ordinal.{0}} (hS : (S : Set Ordinal.{0}) ⊆ A)
    {ξ : Ordinal.{0}} (hξ : ξ ∈ S) : idx (S.image π) (π ξ) = idx S ξ := by
  unfold idx
  rw [Finset.filter_image, Finset.filter_congr fun x hx ↦ hπ.lt_iff_lt (hS hx) (hS hξ)]
  exact Finset.card_image_of_injOn (hπ.injOn.mono fun x hx ↦ hS (Finset.mem_filter.mp hx).1)

/-- The shape of an instruction. -/
private def pat (i : Ins) : ℕ :=
  (exists_injective_nat (Body ℕ)).choose (i.body.map (idx i.ords))

private theorem eq_of_pat {i j : Ins} (h1 : i.lvl = j.lvl) (h2 : i.ords = j.ords)
    (h3 : i.pat = j.pat) : i = j := by
  refine ext' h1 ?_
  have h := (exists_injective_nat (Body ℕ)).choose_spec h3
  rw [← h2] at h
  exact Body.map_inj (idx_strictMonoOn i.ords).injOn
    (Finset.coe_subset.mpr (Finset.subset_insert _ _))
    (Finset.coe_subset.mpr ((Finset.subset_insert _ _).trans h2.ge)) h

private def key (i : Ins) : Ordinal.{0} ×ₗ ℕ ×ₗ Colex (Finset Ordinal.{0}) ×ₗ ℕ :=
  toLex (i.lvl, toLex (i.body.depth, toLex (toColex i.ords, i.pat)))

private theorem key_injective : Function.Injective key := fun i j h ↦ by
  simp only [key, EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq] at h
  exact eq_of_pat h.1 h.2.2.1 h.2.2.2

private instance : LinearOrder Ins := LinearOrder.lift' key key_injective

private instance : WellFoundedLT Ins := InvImage.wf key wellFounded_lt

private theorem lt_iff {i j : Ins} : i < j ↔ i.lvl < j.lvl ∨ i.lvl = j.lvl ∧
    (i.body.depth < j.body.depth ∨ i.body.depth = j.body.depth ∧
      (toColex i.ords < toColex j.ords ∨ toColex i.ords = toColex j.ords ∧ i.pat < j.pat)) := by
  change key i < key j ↔ _
  simp only [key, Prod.Lex.toLex_lt_toLex]

private theorem lt_of_lvl {i j : Ins} (h : i.lvl < j.lvl) : i < j := lt_iff.mpr (Or.inl h)

private theorem lt_of_depth {i j : Ins} (h : i.lvl = j.lvl) (h' : i.body.depth < j.body.depth) :
    i < j := lt_iff.mpr (Or.inr ⟨h, Or.inl h'⟩)

private theorem lvl_mono : Monotone lvl := fun _ _ h ↦
  le_of_not_gt fun hlt ↦ (lt_of_lvl hlt).not_ge h

private def map (π : Ordinal.{0} → Ordinal.{0}) (i : Ins) : Ins := by
  classical
  exact if h : ∀ ξ ∈ (i.body.map π).ords, ξ ≤ π i.lvl then ⟨π i.lvl, i.body.map π, h⟩ else i

private def bot (ν : Ordinal.{0}) : Ins := ⟨ν, .succ, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩

variable {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}}

private theorem map_eq (hπ : StrictMonoOn π A) {i : Ins} (hi : (i.ords : Set Ordinal.{0}) ⊆ A) :
    (i.map π).lvl = π i.lvl ∧ (i.map π).body = i.body.map π := by
  have h : ∀ ξ ∈ (i.body.map π).ords, ξ ≤ π i.lvl := fun ξ hξ ↦ by
    rw [Body.ords_map, Finset.mem_image] at hξ
    obtain ⟨ζ, hζ, rfl⟩ := hξ
    exact (hπ.le_iff_le (hi (Finset.mem_insert_of_mem hζ)) (hi (Finset.mem_insert_self _ _))).mpr
      (i.le ζ hζ)
  rw [map, dite_eq_left h]
  exact ⟨rfl, rfl⟩

private theorem ords_map (hπ : StrictMonoOn π A) {i : Ins}
    (hi : (i.ords : Set Ordinal.{0}) ⊆ A) : (i.map π).ords = i.ords.image π := by
  rw [ords, (map_eq hπ hi).1, (map_eq hπ hi).2, Body.ords_map, ords, Finset.image_insert]

private theorem pat_map (hπ : StrictMonoOn π A) {i : Ins}
    (hi : (i.ords : Set Ordinal.{0}) ⊆ A) : (i.map π).pat = i.pat := by
  unfold pat
  rw [ords_map hπ hi, (map_eq hπ hi).2, Body.map_map]
  exact congrArg _ (Body.map_congr fun ξ hξ ↦ idx_image hπ hi (Finset.mem_insert_of_mem hξ))

private theorem map_lt (hπ : StrictMonoOn π A) {i j : Ins}
    (hi : (i.ords : Set Ordinal.{0}) ⊆ A) (hj : (j.ords : Set Ordinal.{0}) ⊆ A) (h : i < j) :
    i.map π < j.map π := by
  rw [lt_iff] at h ⊢
  rw [(map_eq hπ hi).1, (map_eq hπ hj).1, (map_eq hπ hi).2, (map_eq hπ hj).2, Body.depth_map,
    Body.depth_map, ords_map hπ hi, ords_map hπ hj, pat_map hπ hi, pat_map hπ hj]
  rcases h with h | ⟨h1, h | ⟨h2, h | ⟨h3, h⟩⟩⟩
  · exact Or.inl (hπ (hi (Finset.mem_insert_self _ _)) (hj (Finset.mem_insert_self _ _)) h)
  · exact Or.inr ⟨congrArg π h1, Or.inl h⟩
  · exact Or.inr ⟨congrArg π h1, Or.inr ⟨h2, Or.inl ((colex_image_le hπ hi hj h.le).lt_of_ne
      fun he ↦ h.ne (congrArg toColex (image_inj hπ.injOn hi hj (toColex.injective he))))⟩⟩
  · exact Or.inr ⟨congrArg π h1, Or.inr ⟨h2, Or.inr ⟨by
      rw [toColex.injective h3], h⟩⟩⟩

private theorem map_surj (hπ : StrictMonoOn π A) {j : Ins}
    (hj : (j.ords : Set Ordinal.{0}) ⊆ π '' A) :
    ∃ i : Ins, (i.ords : Set Ordinal.{0}) ⊆ A ∧ i.map π = j := by
  let ρ := Function.invFunOn π A
  have hρ (x : Ordinal.{0}) (hx : x ∈ π '' A) : ρ x ∈ A ∧ π (ρ x) = x :=
    ⟨Function.invFunOn_mem hx, Function.invFunOn_eq hx⟩
  have hm : StrictMonoOn ρ (π '' A) := fun x hx y hy hxy ↦ by
    rwa [← hπ.lt_iff_lt (hρ x hx).1 (hρ y hy).1, (hρ x hx).2, (hρ y hy).2]
  have hA : ((j.map ρ).ords : Set Ordinal.{0}) ⊆ A := fun ξ hξ ↦ by
    rw [ords_map hm hj, Finset.coe_image] at hξ
    obtain ⟨x, hx, rfl⟩ := hξ
    exact (hρ x (hj hx)).1
  refine ⟨j.map ρ, hA, ext' ?_ ?_⟩
  · rw [(map_eq hπ hA).1, (map_eq hm hj).1, (hρ _ (hj (Finset.mem_insert_self _ _))).2]
  · rw [(map_eq hπ hA).2, (map_eq hm hj).2, Body.map_map]
    exact (Body.map_congr (g := id) fun ξ hξ ↦
      (hρ ξ (hj (Finset.mem_insert_of_mem hξ))).2).trans (Body.map_id' _)

private theorem ords_bot (ν : Ordinal.{0}) : (bot ν).ords = {ν} := rfl

private theorem lt_bot {i : Ins} {ν : Ordinal.{0}} : i < bot ν ↔ i.lvl < ν := by
  rw [lt_iff]
  refine ⟨fun h ↦ h.resolve_right ?_, Or.inl⟩
  rintro ⟨h1, h | ⟨h2, h⟩⟩
  · exact Nat.not_lt_zero _ h
  have h3 : i = bot ν := by
    refine ext' h1 ?_
    cases hb : i.body with
    | succ => rfl
    | _ => simp [hb, bot, Body.depth] at h2
  subst h3
  simp at h

private theorem countable (F : Finset Ordinal.{0}) : {i : Ins | i.ords ⊆ F}.Countable := by
  refine MapsTo.countable_of_injOn (f := fun i ↦ (i.lvl, i.ords, i.pat))
    (t := (F : Set Ordinal.{0}) ×ˢ ((F.powerset : Set (Finset Ordinal.{0})) ×ˢ (univ : Set ℕ)))
    (fun i hi ↦ ⟨hi (Finset.mem_insert_self _ _), Finset.mem_powerset.mpr hi, mem_univ _⟩)
    (fun i _ j _ h ↦ ?_)
    (F.countable_toSet.prod (F.powerset.countable_toSet.prod countable_univ))
  simp only [Prod.mk.injEq] at h
  exact eq_of_pat h.1 h.2.1 h.2.2

end Ins

end Instructions

/-! ### Outputs -/

section Output

namespace Ins

/-- Closure under instructions of levels below `ν`, for given outputs. -/
private def below (prev : Ins → Finset Ordinal.{0}) (ν : Ordinal.{0}) (X : Set Ordinal.{0}) :
    Set Ordinal.{0} :=
  ⋂₀ {A | X ⊆ A ∧ ∀ j : Ins, j.lvl < ν → (j.ords : Set Ordinal.{0}) ⊆ A →
    (prev j : Set Ordinal.{0}) ⊆ A}

private theorem below_congr {f g : Ins → Finset Ordinal.{0}} {ν : Ordinal.{0}}
    (h : ∀ j : Ins, j.lvl < ν → f j = g j) : below f ν = below g ν := by
  funext X
  unfold below
  congr 1
  ext A
  exact and_congr_right fun _ ↦ forall₂_congr fun j hj ↦ by rw [h j hj]

/-- The closure of `G` and `F` meets `[η, b)`, for a finite set `G` of ordinals below `a`. -/
private def Low (cl : Set Ordinal.{0} → Set Ordinal.{0}) (a b η : Ordinal.{0})
    (F : List Ordinal.{0}) (G : Finset Ordinal.{0}) : Prop :=
  (G : Set Ordinal.{0}) ⊆ Iio a ∧ ∃ ζ ∈ cl (G ∪ {x | x ∈ F}), η ≤ ζ ∧ ζ < b

/-- The strict supremum of the closure of `F` and the ordinals below `a`, inside `b`. -/
private def top (cl : Set Ordinal.{0} → Set Ordinal.{0}) (a b : Ordinal.{0})
    (F : List Ordinal.{0}) : Ordinal.{0} :=
  sInf {σ | ∀ ξ ∈ cl (Iio a ∪ {x | x ∈ F}), ξ < b → ξ < σ}

/-- The output, from the outputs at lower levels. -/
private def stepOut (prev : Ins → Finset Ordinal.{0}) (i : Ins) : Finset Ordinal.{0} :=
  match i.body with
  | .succ => {i.lvl + 1}
  | .low a b η F => leastSet (Low (below prev i.lvl) a b η F)
  | .sup a b F => {top (below prev i.lvl) a b F}
  | .ex φ t => leastSet (Wit i.lvl φ t)

/-- The ordinals which an instruction returns. -/
private def out : Ins → Finset Ordinal.{0} :=
  (InvImage.wf lvl (wellFounded_lt (α := Ordinal.{0}))).fix fun i prev ↦ by
    classical exact stepOut (fun j ↦ if h : j.lvl < i.lvl then prev j h else ∅) i

private theorem stepOut_congr {f g : Ins → Finset Ordinal.{0}} {i : Ins}
    (h : ∀ j : Ins, j.lvl < i.lvl → f j = g j) : stepOut f i = stepOut g i := by
  unfold stepOut
  rw [below_congr h]

private theorem out_eq (i : Ins) : out i = stepOut out i := by
  rw [out, WellFounded.fix_eq]
  exact stepOut_congr fun j hj ↦ dite_eq_left hj

/-- Closures under the instructions before one. -/
private abbrev cl (ν : Ordinal.{0}) : Set Ordinal.{0} → Set Ordinal.{0} := hull ords out (bot ν)

private theorem below_eq (ν : Ordinal.{0}) : below out ν = cl ν := by
  funext X
  unfold below cl hull Closed
  simp only [lt_bot]

private theorem out_succ {i : Ins} (h : i.body = .succ) : out i = {i.lvl + 1} := by
  rw [out_eq, stepOut]
  simp only [h]

private theorem out_low {i : Ins} {a b η F} (h : i.body = .low a b η F) :
    out i = leastSet (Low (cl i.lvl) a b η F) := by
  rw [out_eq, stepOut]
  simp only [h, below_eq]

private theorem out_sup {i : Ins} {a b F} (h : i.body = .sup a b F) :
    out i = {top (cl i.lvl) a b F} := by
  rw [out_eq, stepOut]
  simp only [h, below_eq]

private theorem out_ex {i : Ins} {φ t} (h : i.body = .ex φ t) :
    out i = leastSet (Wit i.lvl φ t) := by
  rw [out_eq, stepOut]
  simp only [h]

private theorem top_spec (cl : Set Ordinal.{0} → Set Ordinal.{0}) (a b : Ordinal.{0})
    (F : List Ordinal.{0}) :
    (∀ ξ ∈ cl (Iio a ∪ {x | x ∈ F}), ξ < b → ξ < top cl a b F) ∧
      ∀ σ, (∀ ξ ∈ cl (Iio a ∪ {x | x ∈ F}), ξ < b → ξ < σ) → top cl a b F ≤ σ :=
  ⟨csInf_mem (s := {σ | ∀ ξ ∈ cl (Iio a ∪ {x | x ∈ F}), ξ < b → ξ < σ}) ⟨b, fun _ _ h ↦ h⟩,
    fun _ h ↦ csInf_le' h⟩

/-- Closures have finite character. -/
private theorem finite_char {ν a : Ordinal.{0}} {X : Set Ordinal.{0}} {ζ : Ordinal.{0}}
    (h : ζ ∈ cl ν (Iio a ∪ X)) :
    ∃ G : Finset Ordinal.{0}, (G : Set Ordinal.{0}) ⊆ Iio a ∧ ζ ∈ cl ν (G ∪ X) := by
  classical
  have : Nonempty {G : Finset Ordinal.{0} // (G : Set Ordinal.{0}) ⊆ Iio a} := ⟨⟨∅, by simp⟩⟩
  obtain ⟨G, hG⟩ := mem_iUnion.mp (hull_iUnion
    (ι := {G : Finset Ordinal.{0} // (G : Set Ordinal.{0}) ⊆ Iio a}) (X := Iio a ∪ X)
    (fun _ ↦ bot ν) (fun G ↦ (G.val : Set Ordinal.{0}) ∪ X) (fun G H ↦
      ⟨⟨G.val ∪ H.val, by rw [Finset.coe_union]; exact union_subset G.property H.property⟩,
        le_rfl, le_rfl, union_subset_union_left _ (Finset.coe_subset.mpr Finset.subset_union_left),
        union_subset_union_left _ (Finset.coe_subset.mpr Finset.subset_union_right)⟩)
    (fun _ hi ↦ ⟨⟨∅, by simp⟩, hi⟩) (fun x hx ↦ mem_iUnion.mpr (hx.elim
      (fun hx ↦ ⟨⟨{x}, by simpa using hx⟩, Or.inl (Finset.mem_singleton_self x)⟩)
      fun hx ↦ ⟨⟨∅, by simp⟩, Or.inr hx⟩)) h)
  exact ⟨G.val, G.property, hG⟩

variable {π : Ordinal.{0} → Ordinal.{0}} {A : Set Ordinal.{0}} {β : Ordinal.{0}} {s : Ins}

/-- Closure under instructions for witnesses gives the transfer of truth. -/
private theorem transfers_of_closed (hc : Collapses π A β) (hA : Closed ords out s A)
    {ν : Ordinal.{0}} (hν : ν ∈ A) (hlow : ∀ j : Ins, j.lvl < ν → j < s) (φ : ZFFormula)
    (hφ : ∀ j : Ins, j.lvl = ν → j.body.depth < qd φ + 3 → j < s) : Transfers π A ν φ := by
  induction ν using WellFoundedLT.induction generalizing φ with
  | ind ν ih =>
    refine transfers hc hν (fun μ hμ hμν ψ ↦ ih μ hμν hμ (fun j hj ↦ hlow j (hj.trans hμν)) ψ
      fun j hj _ ↦ hlow j (hj.trans_lt hμν)) φ fun ψ hψ t ht hG ↦ ?_
    obtain ⟨-, htν⟩ := hG.choose_spec.1
    let i : Ins := ⟨ν, .ex ψ t, fun ξ hξ ↦ (htν ξ hξ).le⟩
    have h := hA i (hφ i rfl (Nat.add_lt_add_right hψ 3)) (by
      rw [ords, Finset.coe_insert]
      exact insert_subset hν ht)
    rw [out_ex rfl] at h
    exact ⟨_, h, leastSet_mem hG⟩

private theorem image_list (π : Ordinal.{0} → Ordinal.{0}) (F : List Ordinal.{0}) :
    π '' {x | x ∈ F} = {x | x ∈ F.map π} := by
  ext x
  simp [List.mem_map]

private theorem cond (hc : Collapses π A β) (hA : Closed ords out s A) (i : Ins) (hi : i < s)
    (hiA : (i.ords : Set Ordinal.{0}) ⊆ A) : out (i.map π) = (out i).image π := by
  induction hν : i.lvl using WellFoundedLT.induction generalizing i with
  | ind ν ih =>
    obtain ⟨hl, hb⟩ := map_eq hc.1 hiA
    have hiv : ν ∈ A := hν ▸ hiA (Finset.mem_insert_self _ _)
    have hbA (ξ : Ordinal.{0}) (h : ξ ∈ i.body.ords) : ξ ∈ A := hiA (Finset.mem_insert_of_mem h)
    have hlow (j : Ins) (hj : j.lvl < ν) : j < s := (lt_of_lvl (hj.trans_eq hν.symm)).trans hi
    have hAν : Closed ords out (bot ν) A := hA.mono (le_of_not_gt fun h ↦
      (lt_bot.mp h).ne' (le_antisymm (lvl_mono hi.le |>.trans' hν.ge) (lvl_mono h.le)) |>.elim)
    have hcl {Y : Set Ordinal.{0}} (hY : Y ⊆ A) : cl (π ν) (π '' Y) = π '' cl ν Y := by
      refine hull_collapse (fun j hj ↦ ords_map hc.1 hj) (fun j hj ↦ map_surj hc.1 hj) hc hAν
        (fun j hj hjA ↦ ih j.lvl (lt_bot.mp hj) j (hlow j (lt_bot.mp hj)) hjA rfl)
        (fun j hj ↦ ?_) hY
      rw [lt_bot, lt_bot, (map_eq hc.1 hj).1]
      exact hc.1.lt_iff_lt (hj (Finset.mem_insert_self _ _)) hiv
    have hIio {a : Ordinal.{0}} (ha : a ∈ A) : Iio (π a) ⊆ π '' A := fun x hx ↦ by
      rw [hc.2]
      exact (show x < π a from hx).trans (hc.2.le (mem_image_of_mem π ha))
    have hout := hA i hi hiA
    cases hbd : i.body with
    | succ =>
      rw [hbd] at hb
      rw [out_succ hbd, Finset.coe_singleton, singleton_subset_iff, hν] at hout
      rw [out_succ hbd, out_succ hb, hl, hν, Finset.image_singleton, hc.succ hiv hout]
    | low a b η F =>
      rw [hbd] at hb hbA
      have ha : a ∈ A := hbA a (by simp [Body.ords])
      have hbb : b ∈ A := hbA b (by simp [Body.ords])
      have hη : η ∈ A := hbA η (by simp [Body.ords])
      have hF : {x | x ∈ F} ⊆ A := fun x hx ↦ hbA x (by
        have hx : x ∈ F := hx
        simp [Body.ords, hx])
      rw [out_low hbd, hν] at hout ⊢
      rw [out_low hb, hl, hν]
      refine leastSet_image hc.1 hout (fun G hG ↦ and_congr ?_ ?_) fun G hG ↦
        hG.1.trans (hIio ha)
      · rw [Finset.coe_image, image_subset_iff]
        exact forall₂_congr fun x hx ↦ (hc.1.lt_iff_lt (hG hx) ha).symm
      · have hY := union_subset hG hF
        rw [Finset.coe_image, ← image_list, ← image_union, hcl hY]
        constructor
        · rintro ⟨ζ, hζ, h1, h2⟩
          have hζA := hull_min hY hAν hζ
          exact ⟨π ζ, mem_image_of_mem π hζ, (hc.1.le_iff_le hη hζA).mpr h1,
            (hc.1.lt_iff_lt hζA hbb).mpr h2⟩
        · rintro ⟨_, ⟨ζ, hζ, rfl⟩, h1, h2⟩
          have hζA := hull_min hY hAν hζ
          exact ⟨ζ, hζ, (hc.1.le_iff_le hη hζA).mp h1, (hc.1.lt_iff_lt hζA hbb).mp h2⟩
    | sup a b F =>
      have hle := i.le
      rw [hbd] at hb hbA hle
      have ha : a ∈ A := hbA a (by simp [Body.ords])
      have hbb : b ∈ A := hbA b (by simp [Body.ords])
      have hF : {x | x ∈ F} ⊆ A := fun x hx ↦ hbA x (by
        have hx : x ∈ F := hx
        simp [Body.ords, hx])
      rw [out_sup hbd, hν, Finset.coe_singleton, singleton_subset_iff] at hout
      rw [out_sup hbd, out_sup hb, hl, hν, Finset.image_singleton]
      congr 1
      have hY : A ∩ Iio a ∪ {x | x ∈ F} ⊆ A := union_subset inter_subset_left hF
      have himg : Iio (π a) ∪ {x | x ∈ F.map π} = π '' (A ∩ Iio a ∪ {x | x ∈ F}) := by
        rw [image_union, image_list]
        congr 1
        ext x
        constructor
        · intro hx
          obtain ⟨y, hy, rfl⟩ := hIio ha hx
          exact ⟨y, ⟨hy, (hc.1.lt_iff_lt hy ha).mp hx⟩, rfl⟩
        · rintro ⟨y, ⟨hy, hya⟩, rfl⟩
          exact hc.1 hy ha hya
      have h1 := top_spec (cl ν) a b F
      have h2 := top_spec (cl (π ν)) (π a) (π b) (F.map π)
      rw [himg, hcl hY] at h2
      apply le_antisymm
      · refine h2.2 _ ?_
        rintro _ ⟨ζ, hζ, rfl⟩ hζb
        have hζA := hull_min hY hAν hζ
        exact hc.1 hζA hout (h1.1 ζ (hull_mono le_rfl
          (union_subset_union_left _ inter_subset_right) hζ) ((hc.1.lt_iff_lt hζA hbb).mp hζb))
      · refine le_of_not_gt fun hlt ↦ ?_
        obtain ⟨τ, hτ, he⟩ := hIio hout hlt
        rw [← he] at hlt h2
        have hτt := (hc.1.lt_iff_lt hτ hout).mp hlt
        have hex : ∃ ζ ∈ cl ν (Iio a ∪ {x | x ∈ F}), τ ≤ ζ ∧ ζ < b := by
          by_contra! hn
          exact (h1.2 τ fun ξ hξ hξb ↦ lt_of_not_ge fun h ↦ (hn ξ hξ h).not_gt hξb).not_gt hτt
        obtain ⟨ζ, hζ, h3, h4⟩ := hex
        obtain ⟨G, hG, hζG⟩ := finite_char hζ
        have hP : ∃ G, Low (cl ν) a b τ F G := ⟨G, hG, ζ, hζG, h3, h4⟩
        have hτν : τ ≤ ν := (h3.trans h4.le).trans ((hle b (by simp [Body.ords])).trans_eq hν)
        let j : Ins := ⟨ν, .low a b τ F, fun ξ hξ ↦ by
          simp only [Body.ords, Finset.mem_insert] at hξ hle
          rcases hξ with rfl | rfl | rfl | hξ
          · exact (hle _ (Or.inl rfl)).trans_eq hν
          · exact (hle _ (Or.inr (Or.inl rfl))).trans_eq hν
          · exact hτν
          · exact (hle _ (Or.inr (Or.inr hξ))).trans_eq hν⟩
        have hj : j < s := (lt_of_depth hν.symm (by rw [hbd]; exact Nat.lt_succ_self 1)).trans hi
        have hjo := hA j hj fun ξ hξ ↦ by
          simp only [ords, j, Body.ords, Finset.coe_insert, mem_insert_iff, Finset.mem_coe,
            List.mem_toFinset] at hξ
          rcases hξ with rfl | rfl | rfl | rfl | hξ
          · exact hiv
          · exact ha
          · exact hbb
          · exact hτ
          · exact hF hξ
        rw [out_low rfl] at hjo
        obtain ⟨h5, x, hx, h6, h7⟩ := leastSet_mem hP
        have hsub := union_subset_union_left {x | x ∈ F} (subset_inter hjo h5)
        have hxA := hull_min hY hAν (hull_mono le_rfl hsub hx)
        exact (h2.1 (π x) (mem_image_of_mem π (hull_mono le_rfl hsub hx))
          (hc.1 hxA hbb h7)).not_ge ((hc.1.le_iff_le hτ hxA).mpr h6)
    | ex φ t =>
      rw [hbd] at hb hbA
      have hT : Transfers π A ν φ := transfers_of_closed hc hA hiv hlow φ fun j hj hd ↦
        (lt_of_depth (hj.trans hν.symm) (by rw [hbd]; exact hd)).trans hi
      rw [out_ex hbd, hν] at hout ⊢
      rw [out_ex hb, hl, hν]
      by_cases ht : t.Valid
      · have h := wit_iff hc hiv hT ht hbA
        exact leastSet_image hc.1 hout h.1 h.2
      · have h1 : ¬ ∃ G, Wit ν φ t G := fun ⟨_, h⟩ ↦ ht h.1.1
        have h2 : ¬ ∃ G, Wit (π ν) φ (t.map π) G := fun ⟨_, h⟩ ↦ by
          obtain ⟨u, hu, huA, he⟩ := Tm.pull hc.1 h.1.1 (by
            rw [Tm.ords_map, Finset.coe_image]
            exact image_mono hbA)
          exact ht (Tm.map_inj hc.1.injOn huA hbA he ▸ hu)
        rw [leastSet, leastSet, dite_eq_right h1, dite_eq_right h2, Finset.image_empty]

end Ins

end Output

/-! ### The machine from constructibility -/

section Construct

open Tm

private theorem exists_ordinal_formula : ∃ φ : ZFFormula, ∀ ξ : Ordinal.{0},
    (node ξ φ nil).val = ξ.toZFSet := by
  obtain ⟨φ, -, hφ⟩ := PureDelta0.isOrdinal.{0} 0
  refine ⟨φ, fun ξ ↦ ZFSet.ext fun x ↦ ?_⟩
  rw [mem_val_node, Ordinal.mem_toZFSet_iff]
  have key (hx : x ∈ lStage ξ) :
      Realize {z | z ∈ lStage ξ} φ (envCons x nil.env) ↔ x.IsOrdinal := by
    refine hφ _ (fun x y hx hy ↦ isTransitive_lStage ξ x hx hy) _ fun i ↦ ?_
    cases i with
    | zero => exact hx
    | succ i =>
      have h0 : 0 < ξ := pos_of_ne_zero fun h ↦ by
        rw [h, lStage_zero] at hx
        exact ZFSet.notMem_empty _ hx
      exact lStage_mono (succ_le_of_lt h0) (empty_mem_lStage_succ 0)
  constructor
  · rintro ⟨hx, h⟩
    refine ⟨x.rank, ?_, ((key hx).mp h).toZFSet_rank_eq⟩
    rw [← rank_lStage ξ]
    exact ZFSet.rank_lt_of_mem hx
  · rintro ⟨a, ha, rfl⟩
    have h := toZFSet_mem_lStage_of_lt ha
    exact ⟨h, (key h).mpr (ZFSet.isOrdinal_toZFSet a)⟩

/-- Every function on ordinals restricted to an ordinal is computed by instructions, if every set
is constructible. -/
private theorem Ins.decode (hV : ∀ x : ZFSet.{0}, ∃ ν : Ordinal.{0}, x ∈ lStage ν)
    (ρ : Ordinal.{0} → Ordinal.{0}) (κ : Ordinal.{0}) : ∃ (s : Ins) (p : Finset Ordinal.{0}),
      ∀ A, Closed Ins.ords Ins.out s A → (p : Set Ordinal.{0}) ⊆ A → ∀ ξ < κ, ξ ∈ A → ρ ξ ∈ A := by
  classical
  let R : ZFSet.{0} := ZFSet.range fun x : Iio κ ↦ ZFSet.pair x.val.toZFSet (ρ x.val).toZFSet
  obtain ⟨ν₀, hR⟩ := hV R
  obtain ⟨tR, -, h1, h2, h3⟩ := exists_node hR
  obtain ⟨b, hb⟩ : BddAbove (range fun x : Iio κ ↦ ρ x.val) := Ordinal.bddAbove_of_small
  let ν := max ν₀ (max κ b) + 1
  obtain ⟨φ, hφ⟩ := exists_ordinal_formula
  obtain ⟨Φ, -, hΦ⟩ := PureDelta0.pair_mem.{0} 1 0 2
  refine ⟨Ins.bot (ν + 1), insert ν tR.ords, fun A hA hp ξ hξ hξA ↦ ?_⟩
  have hlt {x : Ordinal.{0}} (h : x ≤ max ν₀ (max κ b)) : x < ν := lt_add_one_iff.mpr h
  have h0 : 0 < ν := hlt zero_le
  let t : Tm Ordinal.{0} := cons (node ξ φ nil) (cons tR nil)
  have ht : t.Valid := ⟨⟨trivial, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩, h1, trivial⟩
  have hto (x : Ordinal.{0}) (hx : x ∈ t.ords) : x = ξ ∨ x ∈ tR.ords := by
    simpa [t, Tm.ords] using hx
  have htν (x : Ordinal.{0}) (hx : x ∈ t.ords) : x < ν := by
    rcases hto x hx with rfl | hx
    · exact hlt (hξ.le.trans ((le_max_left _ _).trans (le_max_right _ _)))
    · exact hlt ((h2 x hx).le.trans (le_max_left _ _))
  have hρν : ρ ξ < ν := hlt ((hb (mem_range_self (⟨ξ, hξ⟩ : Iio κ))).trans
    ((le_max_right _ _).trans (le_max_right _ _)))
  have key (w : Tm Ordinal.{0}) (hw : w.Valid) (hwν : ∀ x ∈ w.ords, x < ν) :
      Truth ν Φ (cons w t) ↔ w.val = (ρ ξ).toZFSet := by
    have hv : (cons w t).Valid := ⟨hw, ht⟩
    have hm := (den_mem hv h0 fun x hx ↦ (Finset.mem_union.mp hx).elim (hwν x) (htν x)).2
    refine (hΦ _ (fun x y hx hy ↦ isTransitive_lStage ν x hx hy) _ hm).trans ?_
    change ZFSet.pair (node ξ φ nil).val w.val ∈ tR.val ↔ _
    rw [h3, hφ, ZFSet.mem_range]
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hx
      rw [← h2, Ordinal.toZFSet_injective h1]
    · exact fun h ↦ ⟨⟨ξ, hξ⟩, by rw [h]⟩
  let i : Ins := ⟨ν, .ex Φ t, fun x hx ↦ (htν x hx).le⟩
  have hout := hA i (Ins.lt_bot.mpr (lt_add_one ν)) fun x hx ↦ by
    rcases Finset.mem_insert.mp hx with rfl | hx
    · exact hp (Finset.mem_insert_self _ _)
    · rcases hto x hx with rfl | hx
      · exact hξA
      · exact hp (Finset.mem_insert_of_mem hx)
  rw [Ins.out_ex rfl] at hout
  have hG : Wit ν Φ t {ρ ξ} := by
    have hv : (node (ρ ξ) φ nil).Valid := ⟨trivial, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    have hx (x : Ordinal.{0}) (hx : x ∈ (node (ρ ξ) φ nil).ords) : x < ν := by
      rw [Finset.mem_singleton.mp hx]
      exact hρν
    exact ⟨⟨ht, htν⟩, node (ρ ξ) φ nil, trivial, hv, hx, rfl, (key _ hv hx).mpr (hφ _)⟩
  have hle := Finset.Colex.toColex_le_singleton.mp (leastSet_le hG)
  obtain ⟨-, w, h4, h5, h6, h7, h8⟩ := leastSet_mem ⟨_, hG⟩
  refine hout ?_
  by_contra hn
  have h8 := (key w h5 h6).mp h8
  cases w with
  | node μ ψ u =>
    have hμ : μ ∈ leastSet (Wit ν Φ t) := h7 ▸ Finset.mem_insert_self _ _
    have hsub : (ρ ξ).toZFSet ⊆ lStage μ := fun x hx ↦ by
      rw [← h8] at hx
      exact (mem_val_node.mp hx).1
    have h := ZFSet.rank_mono hsub
    rw [toZFSet_rank_self, rank_lStage] at h
    have he : μ = ρ ξ := le_antisymm (hle μ hμ).1 h
    exact hn (he ▸ hμ)
  | _ => exact h4.elim

/-- The machine for the constructible hierarchy. -/
private def machine (hV : ∀ x : ZFSet.{0}, ∃ ν : Ordinal.{0}, x ∈ lStage ν) : Machine Ins where
  lvl := Ins.lvl
  ords := Ins.ords
  out := Ins.out
  map := Ins.map
  bot := Ins.bot
  lvl_mem i := Finset.mem_insert_self _ _
  ords_le := Ins.ords_le
  lvl_mono := Ins.lvl_mono
  ords_bot := Ins.ords_bot
  bot_le i := le_of_not_gt fun h ↦ (Ins.lt_bot.mp h).false
  bot_mono _ _ h := Ins.lt_of_lvl h
  out_bot _ := Ins.out_succ rfl
  ords_map _ _ hπ _ hi := Ins.ords_map hπ hi
  map_lt _ _ hπ _ _ hi hj h := Ins.map_lt hπ hi hj h
  map_surj _ _ hπ _ hj := Ins.map_surj hπ hj
  cond _ _ _ hc _ hA i hi hiA := Ins.cond hc hA i hi hiA
  bound ν a ha b hb F hF := by
    have hFl : {x | x ∈ F.toList} = (F : Set Ordinal.{0}) := by
      ext x
      simp
    have hle : ∀ ξ ∈ (Body.sup a b F.toList).ords, ξ ≤ ν := fun ξ hξ ↦ by
      simp only [Body.ords, Finset.mem_insert, List.mem_toFinset, Finset.mem_toList] at hξ
      rcases hξ with rfl | rfl | hξ
      · exact ha
      · exact hb
      · exact hF ξ hξ
    have h := Ins.top_spec (Ins.cl ν) a b F.toList
    rw [hFl] at h
    refine ⟨⟨ν, .sup a b F.toList, hle⟩, rfl, fun ξ hξ ↦ ?_, _, Ins.out_sup rfl, h.1, h.2⟩
    simp only [Ins.ords, Body.ords, Finset.coe_insert, mem_insert_iff, Finset.mem_coe,
      List.mem_toFinset, Finset.mem_toList] at hξ
    rcases hξ with h | h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr (Or.inl h))
    · exact Or.inl (Or.inr (Or.inr h))
    · exact Or.inr h
  countable := Ins.countable
  decode := Ins.decode hV

end Construct

/-- The axiom of constructibility gives stationary sets with avoiding sequences at all successor
cardinals. -/
public theorem allAvoid_of_constructible
    (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) : AllAvoid := by
  obtain ⟨-, -, -, -, -, hV⟩ := condensation_class (T := univ) (fun _ _ _ _ ↦ trivial)
    ((satisfies_axL_iff (fun _ _ _ _ ↦ trivial) trivial).mp hL)
  exact allAvoid (machine fun x ↦ by
    obtain ⟨ν, -, h⟩ := (hV x).mp trivial
    exact ⟨ν, h⟩)

/-- The axiom of constructibility implies the full statement: if every countably complete
ultrafilter on an infinite cardinal `κ` is principal, then every countably complete uniform filter
on `κ⁺` has `2 ^ 2 ^ κ⁺` uniform ultrafilter extensions. -/
public theorem proved (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    SourceVariants.HartVanMillFilterUltrafilterCountNoCountablyCompleteUltrafilter :=
  of_avoid (allAvoid_of_constructible hL)

/-- The certificate of consistency for the hypothesis of `proved`. -/
public noncomputable def consistent :
    ConsistentWithZFC (Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :=
  axLConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.TbeOp11776
