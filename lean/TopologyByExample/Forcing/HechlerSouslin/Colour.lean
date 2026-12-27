/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.HechlerSouslin.Traces
public import TopologyByExample.Forcing.Poset.Meets

/-!
# The specialising poset has countable traces

Let `D` be a tree order on `X` in which each element has countably many predecessors and each
set of pairwise incomparable elements is countable. Then for each countable set `C` there are only
countably many sets of the form `{c ∈ C : c is comparable with x}`: outside the countable set of
predecessors of elements of `C`, comparable elements give the same set. It follows that the poset of
finite partial colourings of `X` without comparable elements of one colour has countable traces.

`hasCountableTraces_of_types` has the more general hypothesis that for each countable subset `C` of
`X` countably many elements of `X` represent all the ways in which an element of `X` is related to
the members of `C`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

variable {K : Set ZFSet.{u}} [TransitiveModel K]

/-- The order induced on `ω₁` by a map onto a poset with countable traces has countable traces. -/
theorem HasCountableTraces.pullback {Q : ForcingPoset K} (h : HasCountableTraces K Q)
    {π l : ZFSet.{u}} (hπ : π ∈ K) (hπf : ZFSet.IsFunc (aleph1In K) Q.P π)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In K, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In K, ∀ η ∈ aleph1In K,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    CountableTraces (aleph1In K) l := by
  have hπi := isFunction_of_isFunc hπf
  have hπa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In K) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  have hm {κ ζ : ZFSet.{u}} (hκ : κ ∈ aleph1In K) (hζ : ζ ∈ aleph1In K) :
      Meets (aleph1In K) l κ ζ ↔ Q.Compat (apply π κ) (apply π ζ) := by
    constructor
    · rintro ⟨ρ, hρ, h1, h2⟩
      exact ⟨_, apply_mem_codomain hπf hρ, (hl ρ hρ κ hκ).mp h1, (hl ρ hρ ζ hζ).mp h2⟩
    · rintro ⟨r, hr, h1, h2⟩
      obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
      exact ⟨ρ, hρ, (hl ρ hρ κ hκ).mpr h1, (hl ρ hρ ζ hζ).mpr h2⟩
  intro δ hδ
  have hδK := trans aleph1In_mem hδ
  have hδs := isOrdinal_aleph1In.isTransitive _ hδ
  let A := ZFSet.sep (fun p ↦ ∃ κ ∈ δ, ZFSet.pair κ p ∈ π) Q.P
  have hA : A ∈ K := sep_mem_of_definable ((Delta0Pred.bex_const trans hδK
    (Delta0Pred.pair_mem_const trans nonempty hπ 0 1)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
  have hAc : IsCountableIn K A := SouslinPair.countable_of_relation hA hδK
    (isCountableIn_of_mem_aleph1In hδ) (R := fun p κ ↦ ZFSet.pair κ p ∈ π)
      ((Delta0Pred.pair_mem_const trans nonempty hπ 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
        (fun p hp ↦ (ZFSet.mem_sep.mp hp).2) fun p _ p' _ κ _ h h' ↦ hπi.2 _ _ _ h h'
  obtain ⟨L, hL, hLs, hLc, ht⟩ := h A hA ZFSet.sep_subset hAc
  obtain ⟨δ', hδ', hb⟩ := exists_countable_bound hL hLc (R := fun q ξ ↦ ZFSet.pair ξ q ∈ π)
    ((Delta0Pred.pair_mem_const trans nonempty hπ 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
      fun q hq ↦ by
        obtain ⟨ξ, hξ, rfl⟩ := hπs q (hLs hq)
        exact ⟨ξ, hξ, hπa hξ⟩
  refine ⟨δ', hδ', fun ζ hζ ↦ ?_⟩
  obtain ⟨q, hq, hqt⟩ := ht _ (apply_mem_codomain hπf hζ)
  obtain ⟨ζ', hζ', hζq⟩ := hb q hq
  refine ⟨ζ', hζ', fun κ hκ ↦ ?_⟩
  have hζ'1 := isOrdinal_aleph1In.isTransitive _ hδ' hζ'
  rw [hm (hδs hκ) hζ, hm (hδs hκ) hζ'1, apply_eq_of_mem hπi hζq]
  exact hqt _ (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπf (hδs hκ), κ, hκ, hπa (hδs hκ)⟩)

namespace HechlerSouslin

variable {X D : ZFSet.{u}}

/-- One of the pairs `(x, y)` and `(y, x)` belongs to `D`. -/
@[expose] def Joined (D x y : ZFSet.{u}) : Prop := ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D

private theorem joined_def (d x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Joined (ρ d) (ρ x) (ρ y)) :=
  (PureDelta0.pair_mem x y d).or (PureDelta0.pair_mem y x d)

/-- Countably many elements represent all the ways to be comparable with members of `C`. -/
private theorem exists_types (hX : X ∈ K) (hD : D ∈ K) (hXi : HasInjectionIn K X (aleph1In K))
    (hirr : ∀ x, ZFSet.pair x x ∉ D)
    (htr : ∀ x y z, ZFSet.pair x y ∈ D → ZFSet.pair y z ∈ D → ZFSet.pair x z ∈ D)
    (htree : ∀ x y z, ZFSet.pair x z ∈ D → ZFSet.pair y z ∈ D →
      x = y ∨ ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D)
    (hpred : ∀ y ∈ X, IsCountableIn K (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ D) X))
    (hanti : ∀ A ∈ K, A ⊆ X → (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ D) → IsCountableIn K A)
    {C : ZFSet.{u}} (hC : C ∈ K) (hCX : C ⊆ X) (hCc : IsCountableIn K C) :
    ∃ Y ∈ K, Y ⊆ X ∧ IsCountableIn K Y ∧
      ∀ x ∈ X, ∃ y ∈ Y, ∀ c ∈ C, Joined D x c ↔ Joined D y c := by
  obtain ⟨i, hi, hif, hii⟩ := hXi
  have h1 := aleph1In_mem (M := K)
  have hin := isFunction_of_isFunc hif
  have hia {x : ZFSet.{u}} (hx : x ∈ X) : ZFSet.pair x (apply i x) ∈ i :=
    pair_apply_mem hin ((dom_eq_of_isFunc hif).symm ▸ hx)
  have hi1 {x : ZFSet.{u}} (hx : x ∈ X) := apply_mem_codomain hif hx
  -- the elements of least index with their type
  let A := ZFSet.sep (fun x ↦ ∀ y ∈ X, (∃ ξ ∈ aleph1In K, ∃ η ∈ ξ, ZFSet.pair x ξ ∈ i ∧
    ZFSet.pair y η ∈ i) → ∃ c ∈ C, ¬ (Joined D x c ↔ Joined D y c)) X
  have hA : A ∈ K := sep_mem_of_definable (((PureDelta0.ball 1 ((PureDelta0.bex 3
    (PureDelta0.bex 0 ((PureDelta0.pair_mem 3 1 6).and (PureDelta0.pair_mem 2 0 6)))).imp
      (PureDelta0.bex 5 ((joined_def 7 2 0).iff (joined_def 7 1 0)).not))).toDefinable1 (M := K)
        [X, aleph1In K, i, C, D] (by simp [hX, h1, hi, hC, hD])).of_iff fun _ _ ↦ Iff.rfl) hX
  have hAlt {x y : ZFSet.{u}} (hx : x ∈ A) (hy : y ∈ X) (h : apply i y ∈ apply i x) :
      ∃ c ∈ C, ¬ (Joined D x c ↔ Joined D y c) :=
    (ZFSet.mem_sep.mp hx).2 y hy ⟨_, hi1 (ZFSet.mem_sep.mp hx).1, _, h,
      hia (ZFSet.mem_sep.mp hx).1, hia hy⟩
  let A₁ := ZFSet.sep (fun x ↦ ∃ c ∈ C, ZFSet.pair x c ∈ D) X
  have hA₁ : A₁ ∈ K := sep_mem_of_definable ((Delta0Pred.bex_const trans hC
    (Delta0Pred.pair_mem_const trans nonempty hD 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hX
  have hA₁c : IsCountableIn K A₁ := by
    obtain ⟨α, hα, hb⟩ := exists_countable_bound hC hCc
      (R := fun c γ ↦ ∀ x ∈ X, ZFSet.pair x c ∈ D → ∃ ξ ∈ γ, ZFSet.pair x ξ ∈ i)
      (((PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.bex 2
        (PureDelta0.pair_mem 1 0 6)))).toDefinable2 (M := K) [X, D, i]
          (by simp [hX, hD, hi])).of_iff fun _ _ ↦ Iff.rfl) fun c hc ↦ by
        have hP : ZFSet.sep (fun x ↦ ZFSet.pair x c ∈ D) X ∈ K :=
          sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := K) [c, D]
            (by simp [trans hC hc, hD])).of_iff fun _ _ ↦ Iff.rfl) hX
        obtain ⟨γ, hγ, h⟩ := exists_countable_bound hP (hpred c (hCX hc))
          (R := fun x ξ ↦ ZFSet.pair x ξ ∈ i) ((Delta0Pred.pair_mem_const trans nonempty hi 0 1
            ).toDefinable.of_iff fun _ _ ↦ Iff.rfl) fun x hx ↦
              ⟨_, hi1 (ZFSet.mem_sep.mp hx).1, hia (ZFSet.mem_sep.mp hx).1⟩
        exact ⟨γ, hγ, fun x hx hxc ↦ h x (ZFSet.mem_sep.mpr ⟨hx, hxc⟩)⟩
    refine SouslinPair.countable_of_relation hA₁ (trans h1 hα) (isCountableIn_of_mem_aleph1In hα)
      (R := fun x ξ ↦ ZFSet.pair x ξ ∈ i) ((Delta0Pred.pair_mem_const trans nonempty hi 0 1
        ).toDefinable.of_iff fun _ _ ↦ Iff.rfl) (fun x hx ↦ ?_) fun x hx y hy ξ _ h h' ↦
          hii x (ZFSet.mem_sep.mp hx).1 y (ZFSet.mem_sep.mp hy).1 ξ
            (ZFSet.pair_mem_prod.mp (hif.1 h)).2 h h'
    obtain ⟨hx, c, hc, hxc⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨γ, hγ, h⟩ := hb c hc
    obtain ⟨ξ, hξ, h⟩ := h x hx hxc
    exact ⟨ξ, (isOrdinal_aleph1In.mem hα).isTransitive _ hγ hξ, h⟩
  let A₂ := A \ (A₁ ∪ C)
  have hA₂ : A₂ ∈ K := sdiff_mem hA (union_mem hA₁ hC)
  have hA₂m {x : ZFSet.{u}} (hx : x ∈ A₂) : x ∈ A ∧ x ∉ C ∧ ∀ c ∈ C, ZFSet.pair x c ∉ D := by
    obtain ⟨hxA, h⟩ := ZFSet.mem_sdiff.mp hx
    exact ⟨hxA, fun hc ↦ h (ZFSet.mem_union.mpr (.inr hc)), fun c hc hxc ↦
      h (ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hxA).1, c, hc, hxc⟩)))⟩
  have hA₂c : IsCountableIn K A₂ := by
    refine hanti A₂ hA₂ (fun x hx ↦ (ZFSet.mem_sep.mp (hA₂m hx).1).1) fun x hx y hy hxy ↦ ?_
    obtain ⟨hxA, hxC, hxD⟩ := hA₂m hx
    obtain ⟨hyA, hyC, hyD⟩ := hA₂m hy
    have hxX := (ZFSet.mem_sep.mp hxA).1
    have hyX := (ZFSet.mem_sep.mp hyA).1
    have hsame (c : ZFSet.{u}) (hc : c ∈ C) : Joined D x c ↔ Joined D y c := by
      constructor
      · rintro (h | h)
        · exact (hxD c hc h).elim
        · exact .inr (htr _ _ _ h hxy)
      · rintro (h | h)
        · exact (hyD c hc h).elim
        rcases htree _ _ _ h hxy with rfl | h | h
        exacts [(hxC hc).elim, .inr h, (hxD c hc h).elim]
    rcases (isOrdinal_aleph1In.mem (hi1 hxX)).mem_trichotomous
      (isOrdinal_aleph1In.mem (hi1 hyX)) with h | h | h
    · obtain ⟨c, hc, hn⟩ := hAlt hyA hxX h
      exact hn (hsame c hc).symm
    · obtain rfl := hii x hxX y hyX _ (hi1 hxX) (hia hxX) (h ▸ hia hyX)
      exact hirr x hxy
    · obtain ⟨c, hc, hn⟩ := hAlt hxA hyX h
      exact hn (hsame c hc)
  refine ⟨A, hA, ZFSet.sep_subset, isCountableIn_of_subset hA
    (union_mem hA₂ (union_mem hA₁ hC)) (fun x hx ↦ ?_) (isCountableIn_union hA₂ (union_mem hA₁ hC)
      hA₂c (isCountableIn_union hA₁ hC hA₁c hCc)), fun x hx ↦ ?_⟩
  · by_cases h : x ∈ A₁ ∪ C
    · exact ZFSet.mem_union.mpr (.inr h)
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨hx, h⟩))
  · obtain ⟨y, ⟨hy, hyx⟩, hmin⟩ := (InvImage.wf (fun y : ZFSet.{u} ↦ apply i y)
      ZFSet.mem_wf).has_min {y | y ∈ X ∧ ∀ c ∈ C, Joined D x c ↔ Joined D y c}
        ⟨x, hx, fun _ _ ↦ Iff.rfl⟩
    refine ⟨y, ZFSet.mem_sep.mpr ⟨hy, fun z hz ⟨ξ, _, η, hη, h, h'⟩ ↦ ?_⟩, hyx⟩
    by_contra hno
    push Not at hno
    refine hmin z ⟨hz, fun c hc ↦ (hyx c hc).trans (hno c hc)⟩ ?_
    change apply i z ∈ apply i y
    rwa [apply_eq_of_mem hin h, apply_eq_of_mem hin h']

/-- No member of `k` is comparable with `b` and has its colour. -/
@[expose] def Free (O k b : ZFSet.{u}) : Prop :=
  ∀ a ∈ k, ZFSet.pair a b ∉ O ∧ ZFSet.pair b a ∉ O

theorem compat_iff {hX : X ∈ K} {hD : D ∈ K} {p q : ZFSet.{u}}
    (hp : p ∈ colourConditions K X D) (hq : q ∈ colourConditions K X D) :
    (colourPoset K X D hX hD).Compat p q ↔ ∀ b ∈ q, Free (colourOrder X D) p b := by
  constructor
  · rintro ⟨r, hr, hrp, hrq⟩ b hb a ha
    have h := ((mem_colourConditions hX).mp hr).2.2.2
    have ha := (colourPoset_le_iff.mp hrp).2.2 ha
    have hb := (colourPoset_le_iff.mp hrq).2.2 hb
    exact ⟨h a ha b hb, h b hb a ha⟩
  · intro h
    obtain ⟨hpK, hpY, hpf, hpD⟩ := (mem_colourConditions hX).mp hp
    obtain ⟨hqK, hqY, hqf, hqD⟩ := (mem_colourConditions hX).mp hq
    have hu : p ∪ q ∈ colourConditions K X D := by
      refine (mem_colourConditions hX).mpr ⟨union_mem hpK hqK, fun z hz ↦
        (ZFSet.mem_union.mp hz).elim (hpY ·) (hqY ·), isFiniteIn_union hpK hqK hpf hqf,
          fun a ha b hb ↦ ?_⟩
      rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
      exacts [hpD a ha b hb, (h b hb a ha).1, (h a ha b hb).2, hqD a ha b hb]
    exact ⟨p ∪ q, hu, colourPoset_le_iff.mpr ⟨hu, hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      colourPoset_le_iff.mpr ⟨hu, hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

theorem mem_colourOrder_pair {x y n m : ZFSet.{u}} (hx : x ∈ X) (hy : y ∈ X)
    (hn : n ∈ ZFSet.omega) : ZFSet.pair (ZFSet.pair x n) (ZFSet.pair y m) ∈ colourOrder X D ↔
      n = m ∧ ZFSet.pair x y ∈ D := by
  refine mem_colourOrder.trans ⟨fun ⟨a, _, b, _, k, _, h, h', h''⟩ ↦ ?_, fun ⟨h, h'⟩ ↦
    ⟨x, hx, y, hy, n, hn, rfl, h ▸ rfl, h'⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact ⟨rfl, h''⟩

/-- If countably many elements represent all the ways of being related to a countable set, then the
colouring poset has countable traces. -/
theorem hasCountableTraces_of_types {hX : X ∈ K} {hD : D ∈ K}
    (htypes : ∀ C ∈ K, C ⊆ X → IsCountableIn K C → ∃ Y ∈ K, Y ⊆ X ∧ IsCountableIn K Y ∧
      ∀ x ∈ X, ∃ y ∈ Y, ∀ c ∈ C, Joined D x c ↔ Joined D y c) :
    HasCountableTraces K (colourPoset K X D hX hD) := by
  intro 𝒦 h𝒦 h𝒦P h𝒦c
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  let P := colourConditions K X D
  let O := colourOrder X D
  have hP : P ∈ K := colourConditions_mem hX hD
  have hO : O ∈ K := colourOrder_mem hX hD
  have hm {p : ZFSet.{u}} (hp : p ∈ P) := (mem_colourConditions hX).mp hp
  -- the elements coloured by members of the family
  let U := ZFSet.sUnion 𝒦
  have hU : U ∈ K := sUnion_mem h𝒦
  have hUc : IsCountableIn K U := isCountableIn_sUnion_of_isCountableIn h𝒦 h𝒦c fun k hk ↦
    isCountableIn_of_isFiniteIn (trans h𝒦 hk) (hm (h𝒦P hk)).2.2.1
  let C := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ U) X
  have hC : C ∈ K := sep_mem_of_definable ((Delta0Pred.bex_const trans hw
    (Delta0Pred.pair_mem_const trans nonempty hU 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hX
  have hCc : IsCountableIn K C := by
    refine SouslinPair.countable_of_relation hC hU hUc
      (R := fun x a ↦ ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n) ((Delta0Pred.bex_const trans hw
        (Delta0Pred.isPair trans nonempty 1 0 2)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
          (fun x hx ↦ ?_) ?_
    · obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp hx
      exact ⟨_, h, n, hn, rfl⟩
    rintro x - y - _ - ⟨n, -, rfl⟩ ⟨m, -, h⟩
    exact (ZFSet.pair_inj.mp h).1
  obtain ⟨Y, hY, hYX, hYc, hYt⟩ := htypes C hC ZFSet.sep_subset hCc
  have hZ := prod_mem hY hw
  let F := finSubsetsIn K (ZFSet.prod Y ZFSet.omega)
  have hF : F ∈ K := finSubsetsIn_mem hZ
  have hFc : IsCountableIn K F := hasInjectionIn_finSubsetsIn hZ hw (isCardinalIn_alephNatIn 0)
    (fun _ h ↦ h) (isCountableIn_prod hY hw hYc isCountableIn_omega)
  let R (t p : ZFSet.{u}) := ∀ k ∈ 𝒦, (∀ b ∈ p, Free O k b) ↔ ∀ b ∈ t, Free O k b
  have hfree (k b o : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Free (ρ o) (ρ k) (ρ b)) :=
    PureDelta0.ball k ((PureDelta0.pair_mem 0 (b + 1) (o + 1)).not.and
      (PureDelta0.pair_mem (b + 1) 0 (o + 1)).not)
  have hR : Definable2 K R := ((PureDelta0.ball 2 ((PureDelta0.ball 2 (hfree 1 0 5)).iff
    (PureDelta0.ball 1 (hfree 1 0 5)))).toDefinable2 (M := K) [𝒦, O] (by simp [h𝒦, hO])).of_iff
      fun _ _ ↦ Iff.rfl
  -- replace each coloured element by the representative of its type
  have hrep (n : ℕ) : ∀ p ∈ K, p ⊆ ZFSet.prod X ZFSet.omega → ∀ f ∈ K,
      IsBijection (zfNat n) p f → ∃ t ∈ F, R t p := by
    induction n with
    | zero =>
      intro p _ _ f _ hf
      have he : p = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨i, hi, _⟩ := hf.2.2 z hz
        exact ZFSet.notMem_empty _ hi
      exact ⟨∅, (mem_finSubsetsIn hZ).mpr ⟨empty_mem K, ZFSet.empty_subset _, isFiniteIn_empty⟩,
        fun k _ ↦ he ▸ Iff.rfl⟩
    | succ n ih =>
      intro p hp hpX f hf hfb
      obtain ⟨a, ha, h1, h2, h3⟩ := isBijection_sdiff_singleton hp hf hfb
      obtain ⟨t, ht, hRt⟩ := ih _ h1 (fun z hz ↦ hpX (ZFSet.mem_sdiff.mp hz).1) _ h2 h3
      obtain ⟨x, hx, m, hmω, rfl⟩ := ZFSet.mem_prod.mp (hpX ha)
      obtain ⟨y, hy, hxy⟩ := hYt x hx
      obtain ⟨htK, htZ, htf⟩ := (mem_finSubsetsIn hZ).mp ht
      have hz := ZFSet.pair_mem_prod.mpr ⟨hy, hmω⟩
      refine ⟨insert (ZFSet.pair y m) t, (mem_finSubsetsIn hZ).mpr
        ⟨insert_mem (trans hZ hz) htK, fun z h ↦ ?_, isFiniteIn_insert (trans hZ hz) htK htf⟩,
          fun k hk ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp h with rfl | h
        exacts [hz, htZ h]
      have hone : Free O k (ZFSet.pair x m) ↔ Free O k (ZFSet.pair y m) := by
        refine forall₂_congr fun a ha ↦ ?_
        obtain ⟨c, hc, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((hm (h𝒦P hk)).2.1 ha)
        have hcC : c ∈ C := ZFSet.mem_sep.mpr ⟨hc, n, hn, ZFSet.mem_sUnion.mpr ⟨k, hk, ha⟩⟩
        have h := hxy c hcC
        rw [mem_colourOrder_pair hc hx hn, mem_colourOrder_pair hx hc hmω,
          mem_colourOrder_pair hc (hYX hy) hn, mem_colourOrder_pair (hYX hy) hc hmω]
        unfold Joined at h
        by_cases hnm : n = m
        · subst hnm
          tauto
        · have := Ne.symm hnm
          tauto
      constructor
      · intro h b hb
        rcases ZFSet.mem_insert_iff.mp hb with rfl | hb
        · exact hone.mp (h _ ha)
        · exact (hRt k hk).mp (fun b hb ↦ h b (ZFSet.mem_sdiff.mp hb).1) b hb
      · intro h b hb
        by_cases hbe : b = ZFSet.pair x m
        · exact hbe ▸ hone.mpr (h _ (ZFSet.mem_insert _ _))
        · exact (hRt k hk).mpr (fun b hb ↦ h b (ZFSet.mem_insert_of_mem _ hb)) b
            (ZFSet.mem_sdiff.mpr ⟨hb, fun h ↦ hbe (ZFSet.mem_singleton.mp h)⟩)
  let F' := ZFSet.sep (fun t ↦ ∃ p ∈ P, R t p) F
  have hF' : F' ∈ K := sep_mem_of_definable ((DefinablePred.bex_const trans hP
    (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl) hF
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hF' hP hR fun t ht ↦
    (ZFSet.mem_sep.mp ht).2
  have hgi := isFunction_of_isFunc hgf
  refine ⟨ran g, ran_mem hg, fun p hp ↦ ?_, isCountableIn_of_hasSurjectionIn (ran_mem hg) hF'
    ⟨g, hg, ⟨fun z hz ↦ ?_, hgf.2⟩, fun q hq ↦ ?_⟩
      (isCountableIn_of_subset hF' hF ZFSet.sep_subset hFc), fun p hp ↦ ?_⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hgf.1 ht)).2
  · obtain ⟨t, ht, q, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ht, mem_ran.mpr ⟨t, hz⟩⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp hq
    exact ⟨t, (ZFSet.pair_mem_prod.mp (hgf.1 ht)).1, ht⟩
  · obtain ⟨hpK, hpX, ⟨n, f, hf, hfb⟩, -⟩ := hm hp
    obtain ⟨t, ht, hRt⟩ := hrep n p hpK hpX f hf hfb
    have ht' : t ∈ F' := ZFSet.mem_sep.mpr ⟨ht, p, hp, hRt⟩
    have hq := apply_mem_codomain hgf ht'
    refine ⟨apply g t, mem_ran.mpr ⟨t, pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ ht')⟩,
      fun k hk ↦ ?_⟩
    rw [compat_iff (h𝒦P hk) hp, compat_iff (h𝒦P hk) hq]
    exact (hRt k hk).trans (hgs t ht' k hk).symm

/-- **The specialising poset has countable traces.** -/
theorem hasCountableTraces_colourPoset {hX : X ∈ K} {hD : D ∈ K}
    (hXi : HasInjectionIn K X (aleph1In K)) (hirr : ∀ x, ZFSet.pair x x ∉ D)
    (htr : ∀ x y z, ZFSet.pair x y ∈ D → ZFSet.pair y z ∈ D → ZFSet.pair x z ∈ D)
    (htree : ∀ x y z, ZFSet.pair x z ∈ D → ZFSet.pair y z ∈ D →
      x = y ∨ ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D)
    (hpred : ∀ y ∈ X, IsCountableIn K (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ D) X))
    (hanti : ∀ A ∈ K, A ⊆ X → (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ D) → IsCountableIn K A) :
    HasCountableTraces K (colourPoset K X D hX hD) :=
  hasCountableTraces_of_types fun _ hC hCX hCc ↦
    exists_types hX hD hXi hirr htr htree hpred hanti hC hCX hCc

end HechlerSouslin

end TopologyByExample.Forcing
