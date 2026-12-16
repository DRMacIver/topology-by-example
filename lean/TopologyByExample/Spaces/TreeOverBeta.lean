/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.StoneCechNaturals
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Baire.Lemmas

/-!
# A compact sequentially discrete space that is not Baire

Let `Z` be the set of finite lists of naturals, viewed as a tree in which the children of `l`
are the lists `n :: l`, and fix a free ultrafilter `𝒰` on `ℕ`. Declare a set `W ⊆ Z`
*tree-open* if every `l ∈ W` has `𝒰`-many children in `W`. This gives a countable crowded `T₁`
space.

The space `X` has a *low* copy of the Stone–Čech compactification `βZ` and a *high* copy of `Z`.
A set `O` is open when its high part is tree-open and every low point `q ∈ O` has a set `A ∈ q`
with all low `r ∋ A` in `O` and all high `l ∈ A` in `O`, except the high twin of `q` when `q` is
principal.

* `X` is compact: a finite cover of `βZ` by basic sets covers all high points but finitely many
  twins.
* `X` is not Baire: the high part is a nonempty countable open set without isolated points.
* `X` is sequentially discrete: it is `T₁`, and for every point `x` and infinite set `R` avoiding
  `x` some open neighbourhood of `x` misses infinitely many points of `R`. For infinite sets of
  high points this uses *thin* sets (each node has a non-`𝒰` set of children in them), which are
  tree-closed; for low points it uses that `βZ` has no nontrivial convergent sequences.

The declarations are in the namespace `TopologyByExample.TreeOverBeta`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.TreeOverBeta

/-- The tree. -/
abbrev Z : Type := List ℕ

/-- The fixed free ultrafilter on `ℕ`. -/
noncomputable abbrev hf : Ultrafilter ℕ := hyperfilter ℕ

/-- Tree-open sets: every point has `𝒰`-many children in the set. -/
def TOpen (W : Set Z) : Prop := ∀ l ∈ W, {n | n :: l ∈ W} ∈ hf

/-- Thin sets: every node has a non-`𝒰` set of children in the set. -/
def Thin (D : Set Z) : Prop := ∀ l, {n | n :: l ∈ D} ∉ hf

theorem tOpenCompl {D : Set Z} (h : Thin D) : TOpen Dᶜ := fun l _ ↦
  Ultrafilter.compl_mem_iff_notMem.2 (h l)

theorem thinMono {D D' : Set Z} (h : Thin D) (hD : D' ⊆ D) : Thin D' := fun l hl ↦
  h l (mem_of_superset hl fun _ hn ↦ hD hn)

/-- An infinite set has an infinite subset outside a given ultrafilter. -/
theorem existsInfiniteNotMem {α : Type} {S : Set α} (hS : S.Infinite) (q : Ultrafilter α) :
    ∃ S' ⊆ S, S'.Infinite ∧ S' ∉ q := by
  let e := hS.natEmbedding S
  let S₁ : Set α := range fun n ↦ (e (2 * n) : α)
  let S₂ : Set α := range fun n ↦ (e (2 * n + 1) : α)
  have hinj : Function.Injective fun n ↦ (e n : α) := fun a b h ↦ e.injective (Subtype.ext h)
  have h₁ : S₁.Infinite := infinite_range_of_injective fun a b h ↦ by
    have := hinj h; omega
  have h₂ : S₂.Infinite := infinite_range_of_injective fun a b h ↦ by
    have := hinj h; omega
  have hsub₁ : S₁ ⊆ S := by rintro _ ⟨n, rfl⟩; exact (e _).property
  have hsub₂ : S₂ ⊆ S := by rintro _ ⟨n, rfl⟩; exact (e _).property
  by_cases hq : S₁ ∈ q
  · refine ⟨S₂, hsub₂, h₂, fun hq₂ ↦ ?_⟩
    obtain ⟨x, ⟨a, ha⟩, ⟨b, hb⟩⟩ := q.nonempty_of_mem (inter_mem hq hq₂)
    have := hinj (ha.trans hb.symm)
    omega
  · exact ⟨S₁, hsub₁, h₁, hq⟩

/-- Every infinite set of nodes has an infinite thin subset. -/
theorem existsThin {S : Set Z} (hS : S.Infinite) : ∃ D ⊆ S, D.Infinite ∧ Thin D := by
  by_cases h : ∃ l, {n | n :: l ∈ S}.Infinite
  · obtain ⟨l, hl⟩ := h
    obtain ⟨M, hMS, hM, hMnot⟩ := existsInfiniteNotMem hl hf
    refine ⟨(· :: l) '' M, ?_, hM.image fun a _ b _ h ↦ (List.cons.inj h).1, fun l' hl' ↦ hMnot ?_⟩
    · rintro _ ⟨n, hn, rfl⟩; exact hMS hn
    · refine mem_of_superset hl' fun n hn ↦ ?_
      obtain ⟨m, hm, hml⟩ := hn
      obtain ⟨rfl, rfl⟩ := List.cons.inj hml
      exact hm
  · push Not at h
    exact ⟨S, subset_rfl, hS, fun l ↦ notMem_hyperfilter_of_finite (h l)⟩

/-! ### The space -/

/-- The points: low ultrafilters and high nodes. -/
inductive X : Type where
  /-- A low point. -/
  | low (q : Ultrafilter Z) : X
  /-- A high point. -/
  | high (l : Z) : X

/-- The condition at a low point. -/
def LowReq (O : Set X) (q : Ultrafilter Z) : Prop :=
  ∃ A ∈ q, (∀ r : Ultrafilter Z, A ∈ r → X.low r ∈ O) ∧ ∀ l ∈ A, q ≠ pure l → X.high l ∈ O

instance : TopologicalSpace X where
  IsOpen O := TOpen {l | X.high l ∈ O} ∧ ∀ q, X.low q ∈ O → LowReq O q
  isOpen_univ := ⟨fun _ _ ↦ mem_of_superset univ_mem fun _ _ ↦ trivial,
    fun _ _ ↦ ⟨univ, univ_mem, fun _ _ ↦ trivial,
    fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter O₁ O₂ h₁ h₂ := by
    refine ⟨fun l hl ↦ inter_mem (h₁.1 l hl.1) (h₂.1 l hl.2), fun q hq ↦ ?_⟩
    obtain ⟨A₁, hA₁, hl₁, hh₁⟩ := h₁.2 q hq.1
    obtain ⟨A₂, hA₂, hl₂, hh₂⟩ := h₂.2 q hq.2
    exact ⟨A₁ ∩ A₂, inter_mem hA₁ hA₂,
      fun r hr ↦ ⟨hl₁ r (mem_of_superset hr inter_subset_left),
        hl₂ r (mem_of_superset hr inter_subset_right)⟩,
      fun l hl hq ↦ ⟨hh₁ l hl.1 hq, hh₂ l hl.2 hq⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun l hl ↦ ?_, fun q hq ↦ ?_⟩
    · obtain ⟨O, hO, hlO⟩ := mem_sUnion.1 hl
      exact mem_of_superset ((hS O hO).1 l hlO) fun n hn ↦ mem_sUnion.2 ⟨O, hO, hn⟩
    · obtain ⟨O, hO, hqO⟩ := mem_sUnion.1 hq
      obtain ⟨A, hA, hl, hh⟩ := (hS O hO).2 q hqO
      exact ⟨A, hA, fun r hr ↦ mem_sUnion.2 ⟨O, hO, hl r hr⟩,
        fun l hl' hq' ↦ mem_sUnion.2 ⟨O, hO, hh l hl' hq'⟩⟩

theorem isOpenIff (O : Set X) :
    IsOpen O ↔ TOpen {l | X.high l ∈ O} ∧ ∀ q, X.low q ∈ O → LowReq O q := Iff.rfl

/-- The high part is open. -/
theorem isOpenHigh : IsOpen (range X.high) :=
  ⟨fun _ _ ↦ mem_of_superset univ_mem fun _ _ ↦ ⟨_, rfl⟩, fun _ hq ↦ by simp at hq⟩

/-- High points outside a thin set, with low points containing its complement. -/
theorem isOpenAvoid {D : Set Z} (hD : Thin D) :
    IsOpen ({x | ∃ r : Ultrafilter Z, x = X.low r ∧ Dᶜ ∈ r} ∪ X.high '' Dᶜ) := by
  refine ⟨fun l hl ↦ ?_, fun q hq ↦ ?_⟩
  · have hl' : l ∈ Dᶜ := by
      rcases hl with ⟨r, hr, -⟩ | ⟨l', hl', hll'⟩
      · exact X.noConfusion hr
      · exact X.high.inj hll' ▸ hl'
    exact mem_of_superset (tOpenCompl hD l hl') fun n hn ↦ Or.inr ⟨_, hn, rfl⟩
  · have hq' : Dᶜ ∈ q := by
      rcases hq with ⟨r, hr, hDr⟩ | ⟨l', -, hll'⟩
      · exact X.low.inj hr ▸ hDr
      · exact X.noConfusion hll'
    exact ⟨Dᶜ, hq', fun r hr ↦ Or.inl ⟨r, rfl, hr⟩, fun l hl _ ↦ Or.inr ⟨l, hl, rfl⟩⟩

instance : T1Space X := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨fun l hl ↦ ?_, fun q hq ↦ ?_⟩
  · cases x with
    | low r => exact mem_of_superset univ_mem fun n _ ↦ X.noConfusion
    | high l₀ =>
      have hfin : {n : ℕ | n :: l = l₀}.Subsingleton := fun a ha b hb ↦
        (List.cons.inj (ha.trans hb.symm)).1
      refine mem_of_superset (compl_mem_hyperfilter_of_finite hfin.finite) fun n hn h ↦ hn ?_
      exact X.high.inj h
  · cases x with
    | low r =>
      have hqr : q ≠ r := fun h ↦ hq (h ▸ rfl)
      obtain ⟨A, hAq, hAr⟩ : ∃ A ∈ q, A ∉ r := by
        by_contra hcon
        push Not at hcon
        exact hqr (Ultrafilter.ext fun s ↦ ⟨hcon s, fun hs ↦ by
          by_contra hsq
          exact (r.compl_notMem_iff.2 hs) (hcon _ (q.compl_mem_iff_notMem.2 hsq))⟩)
      exact ⟨A, hAq, fun r' hr' h ↦ hAr (X.low.inj h ▸ hr'), fun _ _ _ h ↦ X.noConfusion h⟩
    | high l₀ =>
      by_cases hpure : q = pure l₀
      · refine ⟨{l₀}, hpure ▸ (Ultrafilter.mem_pure.2 rfl), fun _ _ h ↦ X.noConfusion h,
          fun l hl hql h ↦ ?_⟩
        rw [mem_singleton_iff] at hl
        exact hql (hl ▸ hpure)
      · refine ⟨{l₀}ᶜ, ?_, fun _ _ h ↦ X.noConfusion h, fun l hl _ h ↦ hl (X.high.inj h)⟩
        rw [Ultrafilter.compl_mem_iff_notMem]
        intro h
        obtain ⟨y, hy, hqy⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton l₀) h
        rw [mem_singleton_iff] at hy
        exact hpure (hy ▸ hqy)

instance : CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  have hmem : ∀ x : X, ∃ i, x ∈ U i := fun x ↦ mem_iUnion.1 (hcov trivial)
  choose I hI using fun q : Ultrafilter Z ↦ hmem (X.low q)
  choose J hJ using fun l : Z ↦ hmem (X.high l)
  choose A hA hAl hAh using fun q ↦ (hU (I q)).2 q (hI q)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun q ↦ {r : Ultrafilter Z | A q ∈ r})
    (fun q ↦ ultrafilter_isOpen_basic _) fun q _ ↦ mem_iUnion.2 ⟨q, hA q⟩
  let lOf : Ultrafilter Z → Z := fun q ↦ if h : ∃ l, q = pure l then h.choose else []
  refine ⟨F.image I ∪ F.image (fun q ↦ J (lOf q)), fun x _ ↦ ?_⟩
  rw [mem_iUnion₂]
  cases x with
  | low r =>
    obtain ⟨q, hqF, hrq⟩ := mem_iUnion₂.1 (hF (mem_univ r))
    exact ⟨I q, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hqF), hAl q r hrq⟩
  | high l =>
    obtain ⟨q, hqF, hlq⟩ := mem_iUnion₂.1 (hF (mem_univ (pure l)))
    have hlA : l ∈ A q := Ultrafilter.mem_pure.1 hlq
    by_cases hql : q = pure l
    · have hex : ∃ l', q = pure l' := ⟨l, hql⟩
      have hlOf : lOf q = l := by
        simp only [lOf, hex, dite_true]
        exact Ultrafilter.pure_injective (hex.choose_spec.symm.trans hql)
      refine ⟨J (lOf q), Finset.mem_union_right _ (Finset.mem_image_of_mem _ hqF), ?_⟩
      rw [hlOf]; exact hJ l
    · exact ⟨I q, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hqF), hAh q l hlA hql⟩

/-! ### Not Baire -/

theorem notIsOpenSingletonHigh (l : Z) : ¬ IsOpen ({X.high l} : Set X) := by
  intro h
  have := h.1 l rfl
  have hempty : {n : ℕ | n :: l ∈ {l' : Z | X.high l' ∈ ({X.high l} : Set X)}} = ∅ := by
    ext n
    simp only [mem_ofPred_eq, mem_singleton_iff, X.high.injEq, mem_empty_iff_false, iff_false]
    intro h'
    have := congrArg List.length h'
    simp at this
  rw [hempty] at this
  exact hf.empty_notMem this

theorem notBaireSpace : ¬ BaireSpace X := by
  intro _
  have hdense : Dense (⋂ l : Z, ({X.high l}ᶜ : Set X)) :=
    dense_iInter_of_isOpen (fun l ↦ isOpen_compl_singleton)
      fun l ↦ dense_compl_singleton_iff_not_open.2 (notIsOpenSingletonHigh l)
  obtain ⟨x, hxH, hx⟩ := hdense.inter_open_nonempty _ isOpenHigh ⟨X.high [], [], rfl⟩
  obtain ⟨l, rfl⟩ := hxH
  exact mem_iInter.1 hx l rfl

/-! ### Sequential discreteness -/

/-- A `T₁` space is sequentially discrete if every point has, for each infinite set avoiding it,
a neighbourhood missing infinitely many points of that set. -/
theorem sequentiallyDiscreteOfStar {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (h : ∀ (y : Y) (R : Set Y), y ∉ R → R.Infinite → ∃ O, IsOpen O ∧ y ∈ O ∧ (R \ O).Infinite) :
    SequentiallyDiscreteSpace Y := by
  refine ⟨fun u y hu ↦ ?_⟩
  by_contra hne
  rw [not_eventually, Nat.frequently_atTop_iff_infinite] at hne
  let R := u '' {n | ¬ u n = y}
  by_cases hR : R.Finite
  · obtain ⟨z, hzR, hz⟩ : ∃ z ∈ R, {n | u n = z}.Infinite := by
      by_contra hcon
      push Not at hcon
      refine hne ((hR.biUnion fun z hz ↦ hcon z hz).subset fun n hn ↦ ?_)
      exact mem_iUnion₂.2 ⟨u n, ⟨n, hn, rfl⟩, rfl⟩
    obtain ⟨m, hm, rfl⟩ := hzR
    have hev := hu.eventually (isOpen_compl_singleton.mem_nhds (Ne.symm hm))
    rw [← Nat.frequently_atTop_iff_infinite] at hz
    obtain ⟨n, hn, hn'⟩ := (hz.and_eventually hev).exists
    exact hn' hn
  · obtain ⟨O, hO, hyO, hRO⟩ := h y R (fun ⟨n, hn, hny⟩ ↦ hn hny) hR
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hu.eventually (hO.mem_nhds hyO))
    refine hRO (((finite_Iio N).image u).subset ?_)
    rintro _ ⟨⟨n, -, rfl⟩, hnO⟩
    exact ⟨n, not_le.1 fun h ↦ hnO (hN n h), rfl⟩

/-- An infinite set of ultrafilters avoiding `q` is not almost contained in every basic
neighbourhood of `q`. -/
theorem starBeta {q : Ultrafilter Z} {L : Set (Ultrafilter Z)} (hq : q ∉ L) (hL : L.Infinite) :
    ∃ A ∈ q, {r ∈ L | A ∉ r}.Infinite := by
  by_contra hcon
  push Not at hcon
  let e := hL.natEmbedding L
  have hinj : Function.Injective fun n ↦ (e n : Ultrafilter Z) :=
    fun a b h ↦ e.injective (Subtype.ext h)
  have ht : Tendsto (fun n ↦ (e n : Ultrafilter Z)) atTop (𝓝 q) := by
    refine tendsto_nhds.2 fun O hO hqO ↦ ?_
    obtain ⟨_, ⟨A, rfl⟩, hqA, hAO⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hqO hO
    rw [← Nat.cofinite_eq_atTop, Filter.mem_cofinite]
    exact ((hcon A hqA).preimage hinj.injOn).subset fun n hn ↦
      ⟨(e n).property, fun h ↦ hn (hAO h)⟩
  have := TopologyByExample.extremallyDisconnected_ultrafilter Z
  have : SequentiallyDiscreteSpace (Ultrafilter Z) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht).exists
  exact hq (hn ▸ (e n).property)

theorem star (x : X) (R : Set X) (hxR : x ∉ R) (hR : R.Infinite) :
    ∃ O, IsOpen O ∧ x ∈ O ∧ (R \ O).Infinite := by
  have hsplit : (R ∩ range X.high).Infinite ∨ (R ∩ {y | ∃ r, y = X.low r}).Infinite := by
    by_contra hcon
    push Not at hcon
    refine hR ((hcon.1.union hcon.2).subset fun y hy ↦ ?_)
    cases y with
    | low r => exact Or.inr ⟨hy, r, rfl⟩
    | high l => exact Or.inl ⟨hy, l, rfl⟩
  rcases hsplit with hH | hL
  · -- infinitely many high points
    let S : Set Z := {l | X.high l ∈ R}
    have hS : S.Infinite := by
      refine fun hfin ↦ hH ((hfin.image X.high).subset ?_)
      rintro _ ⟨hy, l, rfl⟩
      exact ⟨l, hy, rfl⟩
    obtain ⟨D₀, hD₀S, hD₀, hthin₀⟩ := existsThin hS
    -- avoid `x` when it is a low point
    obtain ⟨D, hDD₀, hD, hDx⟩ : ∃ D ⊆ D₀, D.Infinite ∧ ∀ q, x = X.low q → D ∉ q := by
      cases x with
      | high _ => exact ⟨D₀, subset_rfl, hD₀, fun _ h ↦ X.noConfusion h⟩
      | low q =>
        obtain ⟨D, hD, hDi, hDq⟩ := existsInfiniteNotMem hD₀ q
        exact ⟨D, hD, hDi, fun q' h ↦ X.low.inj h ▸ hDq⟩
    have hthin := thinMono hthin₀ hDD₀
    refine ⟨_, isOpenAvoid hthin, ?_, ?_⟩
    · cases x with
      | low q => exact Or.inl ⟨q, rfl, Ultrafilter.compl_mem_iff_notMem.2 (hDx q rfl)⟩
      | high l =>
        refine Or.inr ⟨l, fun hl ↦ hxR ?_, rfl⟩
        exact hD₀S (hDD₀ hl)
    · refine (hD.image fun a _ b _ h ↦ X.high.inj h).mono ?_
      rintro _ ⟨l, hl, rfl⟩
      refine ⟨hD₀S (hDD₀ hl), ?_⟩
      rintro (⟨r, hr, -⟩ | ⟨l', hl', hll'⟩)
      · exact X.noConfusion hr
      · exact hl' (X.high.inj hll' ▸ hl)
  · -- infinitely many low points
    cases x with
    | high l =>
      refine ⟨range X.high, isOpenHigh, ⟨l, rfl⟩, hL.mono ?_⟩
      rintro _ ⟨hy, r, rfl⟩
      exact ⟨hy, fun ⟨l', hl'⟩ ↦ X.noConfusion hl'⟩
    | low q =>
      let L : Set (Ultrafilter Z) := {r | X.low r ∈ R}
      have hLi : L.Infinite := by
        refine fun hfin ↦ hL ((hfin.image X.low).subset ?_)
        rintro _ ⟨hy, r, rfl⟩
        exact ⟨r, hy, rfl⟩
      obtain ⟨A, hAq, hA⟩ := starBeta (L := L) hxR hLi
      refine ⟨{y | ∃ r : Ultrafilter Z, y = X.low r ∧ A ∈ r} ∪ range X.high, ⟨?_, ?_⟩,
        Or.inl ⟨q, rfl, hAq⟩, ?_⟩
      · intro l _
        exact mem_of_superset univ_mem fun n _ ↦ Or.inr ⟨_, rfl⟩
      · intro r hr
        have hAr : A ∈ r := by
          rcases hr with ⟨r', hr', hAr'⟩ | ⟨l, hl⟩
          · exact X.low.inj hr' ▸ hAr'
          · exact X.noConfusion hl
        exact ⟨A, hAr, fun r' hr' ↦ Or.inl ⟨r', rfl, hr'⟩, fun l _ _ ↦ Or.inr ⟨l, rfl⟩⟩
      · refine (hA.image fun a _ b _ h ↦ X.low.inj h).mono ?_
        rintro _ ⟨r, ⟨hrL, hAr⟩, rfl⟩
        refine ⟨hrL, ?_⟩
        rintro (⟨r', hr', hAr'⟩ | ⟨l, hl⟩)
        · exact hAr (X.low.inj hr' ▸ hAr')
        · exact X.noConfusion hl

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace X :=
  sequentiallyDiscreteOfStar star

end TopologyByExample.TreeOverBeta
