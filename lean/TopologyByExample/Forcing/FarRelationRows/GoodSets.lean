/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Poset
public import TopologyByExample.Forcing.FarRelationRows.Setting
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.NoNewReals.Chain
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Countable families of positive sets

Let `J` be a set of sets of natural numbers, and call a set positive if it is not in `J`. Let `z` be
a family of positive sets closed under intersections, and let `R` be a relation of being far
without a free sequence of length `ω₁`. If `W` has a complement far from a member of `z`, then there
is a countable family of subsets of `W`, each with a complement far from a positive set, such that
each set around `z` contains one of them up to a set in `J`. Otherwise a recursion of length `ω₁`
gives a free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {A C F J K L O W W' z α : ZFSet.{u}}

/-- The relation has no free sequence of length `ω₁` in the model. -/
@[expose] def NoFree (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, ∀ B ∈ V, ¬ IsFreeSequenceOn V (aleph1In V) (reals V) ZFSet.omega R A B

/-- Some member of `z` is far from the complement of `W`. -/
@[expose] def Around (V : Set ZFSet.{u}) [TransitiveModel V] (R z W : ZFSet.{u}) : Prop :=
  ∃ F ∈ reals V, F ∈ z ∧ Far R (co W) F

/-- Some set outside `J` is far from the complement of `O`. -/
@[expose] def Positive (V : Set ZFSet.{u}) [TransitiveModel V] (R J O : ZFSet.{u}) : Prop :=
  ∃ K ∈ reals V, Far R (co O) K ∧ K ∉ J

theorem Around.positive (h : Around V R z O) (hz : ∀ K ∈ z, K ∉ J) : Positive V R J O :=
  let ⟨F, hF, hFz, h⟩ := h
  ⟨F, hF, h, hz F hFz⟩

theorem Around.inter (S : FarRel V R) (hz : ∀ K ∈ z, ∀ L ∈ z, K ∩ L ∈ z) (hW : W ∈ reals V)
    (hW' : W' ∈ reals V) (h : Around V R z W) (h' : Around V R z W') :
    Around V R z (W ∩ W') := by
  obtain ⟨F, hF, hFk, h⟩ := h
  obtain ⟨F', hF', hFk', h'⟩ := h'
  have hi := inter_reals hF hF'
  exact ⟨F ∩ F', hi, hz F hFk F' hFk', S.co_inter hW hW' hi
    (S.mono_right (co_mem hW) hi hF (fun _ h ↦ (ZFSet.mem_inter.mp h).1) h)
    (S.mono_right (co_mem hW') hi hF' (fun _ h ↦ (ZFSet.mem_inter.mp h).2) h')⟩

theorem Positive.shrink (S : FarRel V R) (hO : O ∈ reals V) (h : Positive V R J O) :
    ∃ O' ∈ reals V, Far R (co O) O' ∧ Positive V R J O' := by
  obtain ⟨K, hK, h, hm⟩ := h
  obtain ⟨O', hO', h1, h2⟩ := S.between (co_mem hO) hK h
  exact ⟨O', hO', h1, K, hK, h2, hm⟩

theorem definable_around (S : FarRel V R) (hz : z ∈ V) : Definable1 V (Around V R z) := by
  unfold Around Far
  exact .bex' (.const reals_mem) (.and (.mem' (.var 0) (.const hz))
    (.mem' (.pair (defTerm_co (.var 1)) (.var 0)) (.const S.rel_mem)))

theorem definable_positive (S : FarRel V R) (hJ : J ∈ V) : Definable1 V (Positive V R J) := by
  unfold Positive Far
  exact .bex' (.const reals_mem) (.and
    (.mem' (.pair (defTerm_co (.var 1)) (.var 0)) (.const S.rel_mem))
    (.not (.mem' (.var 0) (.const hJ))))

namespace FarRel

variable (S : FarRel V R)

include S

/-! ### One step of the recursion -/

/-- Every set `X` around `z` contains some member of `C` up to a set in `J`. -/
@[expose] def _root_.TopologyByExample.Forcing.FarRelationRows.Describes
    (V : Set ZFSet.{u}) [TransitiveModel V] (R J z C : ZFSet.{u}) : Prop :=
  ∀ X ∈ reals V, Around V R z X → ∃ O ∈ C, O ∩ co X ∈ J

private theorem exists_pair (hJV : J ∈ V)
    (hno : ∀ C ∈ V, C ⊆ reals V → IsCountableIn V C → (∀ O ∈ C, Positive V R J O ∧ O ⊆ W) →
      ¬ Describes V R J z C) (hC : C ∈ V) (hCs : C ⊆ reals V) (hCc : IsCountableIn V C)
    (hCg : ∀ O ∈ C, Positive V R J O ∧ O ⊆ W) :
    ∃ A ∈ reals V, ∃ A' ∈ reals V, Far R A A' ∧ Around V R z A' ∧
      ∀ O ∈ C, Positive V R J (O ∩ A) := by
  have hP := reals_mem (V := V)
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hC hP
    (P := fun O O' ↦ Far R (co O) O' ∧ Positive V R J O')
    (.and (.mem' (.pair (defTerm_co (.var 0)) (.var 1)) (.const S.rel_mem))
      ((definable_positive S hJV).app (.var 1))) fun O hO ↦ by
      obtain ⟨O', h1, h2, h3⟩ := Positive.shrink S (hCs hO) (hCg O hO).1
      exact ⟨O', h1, h2, h3⟩
  have hgF := isFunction_of_isFunc hgf
  have hr {O'} (h : O' ∈ ran g) : ∃ O ∈ C, O' = apply g O := by
    obtain ⟨O, hO⟩ := mem_ran.mp h
    exact ⟨O, (ZFSet.pair_mem_prod.mp (hgf.1 hO)).1, (apply_eq_of_mem hgF hO).symm⟩
  have hgr {O} (hO : O ∈ C) := apply_mem_codomain hgf hO
  have := hno (ran g) (ran_mem hg) (fun O' h ↦ by
      obtain ⟨O, hO, rfl⟩ := hr h
      exact hgr hO)
    (isCountableIn_of_hasSurjectionIn (ran_mem hg) hC ⟨g, hg, dom_eq_of_isFunc hgf ▸
      hgF.isFunc_dom_ran, fun y hy ↦ by
        obtain ⟨O, hO⟩ := mem_ran.mp hy
        exact ⟨O, (ZFSet.pair_mem_prod.mp (hgf.1 hO)).1, hO⟩⟩ hCc)
    fun O' h ↦ by
      obtain ⟨O, hO, rfl⟩ := hr h
      exact ⟨(hgs O hO).2, fun n hn ↦ (hCg O hO).2
        (S.subset (hCs hO) (hgr hO) (hgs O hO).1 hn)⟩
  unfold Describes at this
  push Not at this
  obtain ⟨X, hX, ⟨F, hF, hFk, hXF⟩, hXn⟩ := this
  obtain ⟨D, hD, hD1, hD2⟩ := S.between (co_mem hX) hF hXF
  obtain ⟨E, hE, hE1, hE2⟩ := S.between (co_mem hD) hF hD2
  refine ⟨co D, co_mem hD, E, hE, hE1, ⟨F, hF, hFk, hE2⟩, fun O hO ↦ ?_⟩
  have hO' := hCs hO
  refine ⟨apply g O ∩ co X, inter_reals (hgr hO) (co_mem hX), ?_, ?_⟩
  · have hi := inter_reals (hgr hO) (co_mem hX)
    refine S.mono (co_mem (inter_reals hO' (co_mem hD))) (union_reals (co_mem hO') hD) hi ?_
      (S.union (co_mem hO') hD hi ?_ ?_)
    · have := co_inter_subset (A := O) (A' := co D)
      rwa [co_co (sub_omega hD)] at this
    · exact S.mono_right (co_mem hO') hi (hgr hO) (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
        (hgs O hO).1
    · exact S.mono_right hD hi (co_mem hX) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
        (S.symm (co_mem hX) hD hD1)
  · exact hXn _ (mem_ran.mpr ⟨O, pair_apply_mem hgF (dom_eq_of_isFunc hgf ▸ hO)⟩)

/-- The next member of the recursion: a pair `(a, b)` and a countable family `C` of good sets. -/
private def Step (V : Set ZFSet.{u}) [TransitiveModel V] (R J z W E α r y : ZFSet.{u}) : Prop :=
  ∃ a ∈ reals V, ∃ b ∈ reals V, ∃ C ∈ E, y = ZFSet.pair (ZFSet.pair a b) C ∧
    ZFSet.pair a b ∈ R ∧ Around V R z b ∧ W ∈ C ∧
    (∀ O ∈ C, (Positive V R J O ∧ O ⊆ W) ∧ Positive V R J (O ∩ a)) ∧
    ∀ η ∈ α, ∀ a' ∈ reals V, ∀ b' ∈ reals V, ∀ C' ∈ E,
      ZFSet.pair η (ZFSet.pair (ZFSet.pair a' b') C') ∈ r → ∀ O ∈ C',
        O ∩ a' ∈ C ∧ (Around V R z O → O ∩ b' ∈ C)

private theorem definable_step (hJV : J ∈ V) (hz : z ∈ V) (hW : W ∈ V) {E : ZFSet.{u}}
    (hE : E ∈ V) : Definable3 V (Step V R J z W E) := by
  have h1 := S.rel_mem
  have h2 := reals_mem (V := V)
  have h3 := definable_around S hz
  have h4 := definable_positive S hJV
  have h5 : ∀ a ∈ V, ∀ b ∈ V, a ∩ b ∈ V := fun a ha b hb ↦ inter_mem ha hb
  unfold Step
  zfdef [h3, h4, definable_inter] <;> exact h5

omit S in
private theorem countable_sub {X Y : ZFSet.{u}} (hX : X ∈ V) (hY : Y ∈ V) (hc : IsCountableIn V Y)
    (hi : ∀ x ∈ X, ∃ y ∈ Y, x = y ∩ A) (hA : A ∈ V) : IsCountableIn V X := by
  obtain ⟨Z, hZ, hZc, h⟩ := NoNewReals.exists_countable_image (P := fun y x ↦ x = y ∩ A) (by
    zfdef [definable_inter]) hY hc
      fun y hy ↦ ⟨y ∩ A, ⟨inter_mem (trans hY hy) hA, rfl⟩, fun z hz ↦ hz.2⟩
  exact isCountableIn_of_subset hX hZ (fun x hx ↦ (h x).mpr ⟨trans hX hx, hi x hx⟩) hZc

/-- The next member of the recursion exists. -/
private theorem exists_step (hJV : J ∈ V) (hz : z ∈ V) (hzJ : ∀ K ∈ z, K ∉ J)
    (hzi : ∀ K ∈ z, ∀ L ∈ z, K ∩ L ∈ z) (hW : W ∈ reals V) (hWp : Around V R z W)
    (hno : ∀ C ∈ V, C ⊆ reals V → IsCountableIn V C → (∀ O ∈ C, Positive V R J O ∧ O ⊆ W) →
      ¬ Describes V R J z C) (hα : α ∈ aleph1In V) {r : ZFSet.{u}} (hr : r ∈ V)
    (hrf : ZFSet.IsFunc α (ZFSet.prod (ZFSet.prod (reals V) (reals V)) (ctbl V (reals V))) r)
    (hprev : ∀ β ∈ α, Step V R J z W (ctbl V (reals V)) β (restrict r β) (apply r β)) :
    ∃ y ∈ ZFSet.prod (ZFSet.prod (reals V) (reals V)) (ctbl V (reals V)),
      Step V R J z W (ctbl V (reals V)) α r y := by
  have hP := reals_mem (V := V)
  have hE := ctbl_mem hP
  have hin := definable_around S hz
  have hαV := trans aleph1In_mem hα
  let Q (η O : ZFSet.{u}) : Prop := ∃ a' ∈ reals V, ∃ b' ∈ reals V, ∃ C' ∈ ctbl V (reals V),
    ZFSet.pair η (ZFSet.pair (ZFSet.pair a' b') C') ∈ r ∧ ∃ O' ∈ C',
      O = O' ∩ a' ∨ Around V R z O' ∧ O = O' ∩ b'
  have hQ : Definable2 V Q := by
    unfold Q
    zfdef [hin, definable_inter]
  have hrF := isFunction_of_isFunc hrf
  -- the values of the sequence
  have hval {η a b C} (h : ZFSet.pair η (ZFSet.pair (ZFSet.pair a b) C) ∈ r) :
      η ∈ α ∧ a ∈ reals V ∧ b ∈ reals V ∧ C ∈ ctbl V (reals V) ∧ Around V R z b ∧
        ∀ O ∈ C, (Positive V R J O ∧ O ⊆ W) ∧ Positive V R J (O ∩ a) := by
    have hη := (ZFSet.pair_mem_prod.mp (hrf.1 h)).1
    obtain ⟨a', ha, b', hb, C', hC, he, -, hbp, -, hg, -⟩ := hprev η hη
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp ((apply_eq_of_mem hrF h).symm.trans he)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨hη, ha, hb, hC, hbp, hg⟩
  let D := ZFSet.sep (fun O ↦ ∃ η ∈ α, Q η O) (reals V)
  have hD : D ∈ V := sep_mem_of_definable (by zfdef [hQ]) hP
  have hDc : IsCountableIn V D := by
    refine CccPrecaliber.isCountableIn_biUnion hαV hP (isCountableIn_of_mem_aleph1In hα) hQ
      fun η hη ↦ ?_
    obtain ⟨y, hy, -⟩ := hrf.2 η hη
    obtain ⟨ab, hab, C, hC, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hrf.1 hy)).2
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hab
    obtain ⟨hCV, hCs, hCc⟩ := (mem_ctbl hP).mp hC
    have haV := trans hP ha
    have hbV := trans hP hb
    have hX {c : ZFSet.{u}} (hc : c ∈ V) :
        ZFSet.sep (fun O ↦ ∃ O' ∈ C, O = O' ∩ c) (reals V) ∈ V := by
      refine sep_mem_of_definable ?_ hP
      zfdef [definable_inter]
    have hXc {c : ZFSet.{u}} (hc : c ∈ V) := countable_sub (hX hc) hCV hCc
      (fun x hx ↦ (ZFSet.mem_sep.mp hx).2) hc
    refine isCountableIn_of_subset
      (sep_mem_of_definable (hQ.app (.const (trans hαV hη)) (.var 0)) hP)
      (union_mem (hX haV) (hX hbV))
      (fun O hO ↦ ?_)
      (isCountableIn_union (hX haV) (hX hbV) (hXc haV) (hXc hbV))
    obtain ⟨hO, a', -, b', -, C', -, h, O', hO', hor⟩ := ZFSet.mem_sep.mp hO
    obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp (hrF.2 _ _ _ h hy)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rcases hor with h | ⟨-, h⟩
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hO, O', hO', h⟩))
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hO, O', hO', h⟩))
  have hWV := trans hP hW
  have hC : insert W D ∈ V := insert_mem hWV hD
  have hCs : insert W D ⊆ reals V := fun O hO ↦ by
    rcases ZFSet.mem_insert_iff.mp hO with rfl | hO
    exacts [hW, (ZFSet.mem_sep.mp hO).1]
  have hCc := isCountableIn_insert hWV hD hDc
  have hCg : ∀ O ∈ insert W D, Positive V R J O ∧ O ⊆ W := fun O hO ↦ by
    rcases ZFSet.mem_insert_iff.mp hO with rfl | hO
    · exact ⟨hWp.positive hzJ, fun _ h ↦ h⟩
    obtain ⟨-, η, -, a, -, b, -, C, -, h, O', hO', hor⟩ := ZFSet.mem_sep.mp hO
    obtain ⟨-, ha, hb, hC, hbp, hg⟩ := hval h
    have hs := (hg O' hO').1.2
    rcases hor with rfl | ⟨hi, rfl⟩
    · exact ⟨(hg O' hO').2, fun _ h ↦ hs (ZFSet.mem_inter.mp h).1⟩
    · exact ⟨(Around.inter S hzi (((mem_ctbl hP).mp hC).2.1 hO') hb hi hbp).positive hzJ,
        fun _ h ↦ hs (ZFSet.mem_inter.mp h).1⟩
  obtain ⟨a, ha, b, hb, hab, hbp, hg⟩ :=
    S.exists_pair hJV hno hC hCs hCc hCg
  have hCE := (mem_ctbl hP).mpr ⟨hC, hCs, hCc⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hCE⟩, a, ha, b, hb, _, hCE,
    rfl, hab, hbp, ZFSet.mem_insert _ _, fun O hO ↦ ⟨hCg O hO, hg O hO⟩,
    fun η hη a' ha' b' hb' C' hC' h O hO ↦ ?_⟩
  have hO' := ((mem_ctbl hP).mp hC').2.1 hO
  have hm {c} (hc : c ∈ reals V) (hq : Q η (O ∩ c)) : O ∩ c ∈ insert W D :=
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨inter_reals hO' hc, η, hη, hq⟩)
  exact ⟨hm ha' ⟨a', ha', b', hb', C', hC', h, O, hO, .inl rfl⟩,
    fun hi ↦ hm hb' ⟨a', ha', b', hb', C', hC', h, O, hO, .inr ⟨hi, rfl⟩⟩⟩

omit [TransitiveModel V] S in
/-- A set which is finite in some model is finite. -/
theorem finite_of_part {s o : ZFSet.{u}}
    (h : s ⊆ o ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn V s n) : Set.Finite {x | x ∈ s} := by
  obtain ⟨-, n, hn, f, -, hf, hi⟩ := h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
    (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
  · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
  · obtain ⟨y, hy, -⟩ := hf.2 x hx
    have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
    exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩

omit S in
private theorem exists_last {L : Set ZFSet.{u}} (hL : L.Finite) (hne : L.Nonempty)
    (ho : ∀ ξ ∈ L, ξ ∈ aleph1In V) : ∃ ξ ∈ L, ∀ η ∈ L, η ≠ ξ → η ∈ ξ := by
  obtain ⟨ξ, hξ, hm⟩ := Set.exists_max_image L ZFSet.rank hL hne
  refine ⟨ξ, hξ, fun η hη hne ↦ ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ho η hη))
    (isOrdinal_aleph1In.mem (ho ξ hξ)) with h | h | h
  exacts [h, (hne h).elim, ((hm η hη).not_gt (ZFSet.rank_lt_of_mem h)).elim]

/-- **Countable families of positive sets.** Let `J` be a set of sets of natural numbers and call
the other sets positive. Let `z` be a family of positive sets closed under intersections, and let
some member of `z` be far from the complement of `W`. If there is no free sequence, then there is a
countable family of subsets `O` of `W`, each with a positive set far from its complement, such that
for every set `X` around `z` some `O \ X` is in `J`. If `J` is the union of families `I₀, I₁, …`,
then `O \ X` is in one of them. -/
theorem exists_family (hF : NoFree V R) (hJV : J ∈ V) (hJ0 : ∅ ∈ J) (hz : z ∈ V)
    (hzJ : ∀ K ∈ z, K ∉ J) (hzi : ∀ K ∈ z, ∀ L ∈ z, K ∩ L ∈ z) (hW : W ∈ reals V)
    (hWp : Around V R z W) :
    ∃ C ∈ V, C ⊆ reals V ∧ IsCountableIn V C ∧ (∀ O ∈ C, Positive V R J O ∧ O ⊆ W) ∧
      Describes V R J z C := by
  by_contra! hno
  have hP := reals_mem (V := V)
  have hE := ctbl_mem hP
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have h0P : ∅ ∈ reals V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  obtain ⟨f, hf, hstep⟩ := exists_ord_seq_of_step h1 ho
    (prod_mem (prod_mem hP hP) hE)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0P, h0P⟩,
      (mem_ctbl hP).mpr ⟨empty_mem V, ZFSet.empty_subset _, empty_countable⟩⟩)
    (S.definable_step hJV hz (trans hP hW) hE)
    fun α hα r hr hrf hprev ↦ S.exists_step hJV hz hzJ hzi hW hWp hno hα hr hrf hprev
  obtain ⟨hf, hff⟩ := (mem_funsIn h1 (prod_mem (prod_mem hP hP) hE)).mp hf
  have hfF := isFunction_of_isFunc hff
  have hst : ∀ α ∈ aleph1In V, ∃ a b C, a ∈ reals V ∧ b ∈ reals V ∧ C ∈ ctbl V (reals V) ∧
      ZFSet.pair α (ZFSet.pair (ZFSet.pair a b) C) ∈ f ∧ ZFSet.pair a b ∈ R ∧
      Around V R z b ∧ W ∈ C ∧ (∀ O ∈ C, Positive V R J O) ∧
      ∀ η ∈ α, ∀ a' ∈ reals V, ∀ b' ∈ reals V, ∀ C' ∈ ctbl V (reals V),
        ZFSet.pair η (ZFSet.pair (ZFSet.pair a' b') C') ∈ f → ∀ O ∈ C',
          O ∩ a' ∈ C ∧ (Around V R z O → O ∩ b' ∈ C) := fun α hα ↦ by
    obtain ⟨a, ha, b, hb, C, hC, he, h1, h2, h3, h4, h5⟩ := hstep α hα
    refine ⟨a, b, C, ha, hb, hC, he ▸ pair_apply_mem hfF ((dom_eq_of_isFunc hff).symm ▸ hα), h1,
      h2, h3, fun O hO ↦ (h4 O hO).1.1, fun η hη a' ha' b' hb' C' hC' h ↦
        h5 η hη a' ha' b' hb' C' hC' (pair_mem_restrict.mpr ⟨h, hη⟩)⟩
  choose! a b C ha hb hC hfm hab hbp hWC hg hnext using hst
  -- the two sequences
  let F₁ := ZFSet.pairSep (fun ξ x ↦ ∃ y ∈ reals V, ∃ D ∈ ctbl V (reals V),
    ZFSet.pair ξ (ZFSet.pair (ZFSet.pair x y) D) ∈ f) (aleph1In V) (reals V)
  let F₂ := ZFSet.pairSep (fun ξ y ↦ ∃ x ∈ reals V, ∃ D ∈ ctbl V (reals V),
    ZFSet.pair ξ (ZFSet.pair (ZFSet.pair x y) D) ∈ f) (aleph1In V) (reals V)
  have hF₁V : F₁ ∈ V := pairSep_mem (by zfdef) h1 hP
  have hF₂V : F₂ ∈ V := pairSep_mem (by zfdef) h1 hP
  have huniq {ξ x y D} (hξ : ξ ∈ aleph1In V)
      (h : ZFSet.pair ξ (ZFSet.pair (ZFSet.pair x y) D) ∈ f) : x = a ξ ∧ y = b ξ := by
    obtain ⟨h, -⟩ := ZFSet.pair_inj.mp (hfF.2 _ _ _ h (hfm ξ hξ))
    exact ZFSet.pair_inj.mp h
  have hF₁ {ξ x} : ZFSet.pair ξ x ∈ F₁ ↔ ξ ∈ aleph1In V ∧ x = a ξ := by
    rw [pair_mem_sep]
    constructor
    · rintro ⟨hξ, -, y, -, D, -, h⟩
      exact ⟨hξ, (huniq hξ h).1⟩
    · rintro ⟨hξ, rfl⟩
      exact ⟨hξ, ha ξ hξ, b ξ, hb ξ hξ, C ξ, hC ξ hξ, hfm ξ hξ⟩
  have hF₂ {ξ x} : ZFSet.pair ξ x ∈ F₂ ↔ ξ ∈ aleph1In V ∧ x = b ξ := by
    rw [pair_mem_sep]
    constructor
    · rintro ⟨hξ, -, y, -, D, -, h⟩
      exact ⟨hξ, (huniq hξ h).2⟩
    · rintro ⟨hξ, rfl⟩
      exact ⟨hξ, hb ξ hξ, a ξ, ha ξ hξ, C ξ, hC ξ hξ, hfm ξ hξ⟩
  have hsub {Q : ZFSet.{u} → ZFSet.{u} → Prop} :
      ZFSet.pairSep Q (aleph1In V) (reals V) ⊆ ZFSet.prod (aleph1In V) (reals V) := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  refine hF F₁ hF₁V F₂ hF₂V ⟨⟨hsub, fun ξ hξ ↦ ⟨a ξ, hF₁.mpr ⟨hξ, rfl⟩, fun x hx ↦
    (hF₁.mp hx).2⟩⟩, ⟨hsub, fun ξ hξ ↦ ⟨b ξ, hF₂.mpr ⟨hξ, rfl⟩, fun x hx ↦ (hF₂.mp hx).2⟩⟩,
    fun ξ hξ x _ y _ hx hy ↦ ?_, fun η hη s hs t ht hsf htf hsη htη ↦ ?_⟩
  · rw [(hF₁.mp hx).2, (hF₂.mp hy).2]
    exact hab ξ hξ
  have key : ∀ ζ ∈ aleph1In V, ∀ L : Set ZFSet.{u}, L.Finite → (∀ ξ ∈ L, ξ ∈ ζ) →
      (∀ ξ ∈ L, ξ ∈ s ∨ ξ ∈ t) → ∃ O ∈ C ζ, (∀ ξ ∈ L, (ξ ∈ s → O ⊆ b ξ) ∧ (ξ ∈ t → O ⊆ a ξ)) ∧
        ((∀ ξ ∈ L, ξ ∈ s) → Around V R z O) := by
    intro ζ
    induction ζ using ZFSet.inductionOn with
    | _ ζ ih =>
      intro hζ L hL hLζ hLst
      rcases L.eq_empty_or_nonempty with rfl | hne
      · exact ⟨W, hWC ζ hζ, fun _ h ↦ h.elim, fun _ ↦ hWp⟩
      have hLo ξ (hξ : ξ ∈ L) : ξ ∈ aleph1In V := ho.isTransitive _ hζ (hLζ ξ hξ)
      obtain ⟨ξ, hξ, hlast⟩ := exists_last hL hne hLo
      obtain ⟨O, hO, h3, h4⟩ := ih ξ (hLζ ξ hξ) (hLo ξ hξ) (L \ {ξ}) (hL.subset fun _ h ↦ h.1)
        (fun x hx ↦ hlast x hx.1 hx.2) fun x hx ↦ hLst x hx.1
      have hn := hnext ζ hζ ξ (hLζ ξ hξ) _ (ha ξ (hLo ξ hξ)) _ (hb ξ (hLo ξ hξ)) _
        (hC ξ (hLo ξ hξ)) (hfm ξ (hLo ξ hξ)) O hO
      have hOr := ((mem_ctbl hP).mp (hC ξ (hLo ξ hξ))).2.1 hO
      by_cases hs' : ξ ∈ s
      · have hall : ∀ x ∈ L, x ∈ s ∧ x ∉ t := fun x hx ↦ by
          have hnt : x ∉ t := fun hxt ↦ by
            have h5 := htη x hxt
            by_cases hxξ : x = ξ
            · exact ZFSet.mem_irrefl _ (hsη ξ hs' (hxξ ▸ h5))
            · exact ZFSet.mem_asymm h5 (hsη ξ hs' (hlast x hx hxξ))
          exact ⟨(hLst x hx).resolve_right hnt, hnt⟩
        have hi := h4 fun x hx ↦ (hall x hx.1).1
        refine ⟨_, hn.2 hi, fun x hx ↦ ⟨fun hxs ↦ ?_, fun h ↦ ((hall x hx).2 h).elim⟩,
          fun _ ↦ Around.inter S hzi hOr (hb ξ (hLo ξ hξ)) hi (hbp ξ (hLo ξ hξ))⟩
        by_cases hxξ : x = ξ
        · exact fun n hn ↦ hxξ ▸ (ZFSet.mem_inter.mp hn).2
        · exact fun n hn ↦ (h3 x ⟨hx, hxξ⟩).1 hxs (ZFSet.mem_inter.mp hn).1
      · refine ⟨_, hn.1, fun x hx ↦ ?_, fun h ↦ (hs' (h ξ hξ)).elim⟩
        by_cases hxξ : x = ξ
        · subst hxξ
          exact ⟨fun h ↦ (hs' h).elim, fun _ n hn ↦ (ZFSet.mem_inter.mp hn).2⟩
        · exact ⟨fun h n hn ↦ (h3 x ⟨hx, hxξ⟩).1 h (ZFSet.mem_inter.mp hn).1,
            fun h n hn ↦ (h3 x ⟨hx, hxξ⟩).2 h (ZFSet.mem_inter.mp hn).1⟩
  have hc {s : ZFSet.{u}} (hs : s ∈ V)
      (h : s ⊆ aleph1In V ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn V s n) : IsCountableIn V s :=
    let ⟨_, hn, hi⟩ := h.2
    isCountableIn_of_hasInjectionIn hs (trans omega_mem hn) hi
      (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In hn))
  obtain ⟨ζ, hζ, hsζ⟩ := exists_bound_of_isCountableIn_aleph1 (union_mem hs ht)
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hsf.1 ·) (htf.1 ·))
    (isCountableIn_union hs ht (hc hs hsf) (hc ht htf))
  obtain ⟨O, hO, h3, -⟩ := key ζ hζ {x | x ∈ s ∪ t}
    (((finite_of_part hsf).union (finite_of_part htf)).subset fun x hx ↦ ZFSet.mem_union.mp hx)
    hsζ fun x hx ↦ ZFSet.mem_union.mp hx
  obtain ⟨K, hK, hKO, hm⟩ := hg ζ hζ O hO
  obtain ⟨n, hn⟩ := (ZFSet.eq_empty_or_nonempty K).resolve_left fun h ↦ hm (h ▸ hJ0)
  have hnO := S.subset (((mem_ctbl hP).mp (hC ζ hζ)).2.1 hO) hK hKO hn
  refine ⟨n, sub_omega hK hn, fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_⟩
  · exact ⟨_, hb ξ (hsf.1 hξ), hF₂.mpr ⟨hsf.1 hξ, rfl⟩,
      (h3 ξ (ZFSet.mem_union.mpr (.inl hξ))).1 hξ hnO⟩
  · exact ⟨_, ha ξ (htf.1 hξ), hF₁.mpr ⟨htf.1 hξ, rfl⟩,
      (h3 ξ (ZFSet.mem_union.mpr (.inr hξ))).2 hξ hnO⟩

end FarRel

end TopologyByExample.Forcing.FarRelationRows
