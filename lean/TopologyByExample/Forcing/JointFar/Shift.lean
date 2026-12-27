/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Families
public import TopologyByExample.Forcing.JointFar.Setting
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Moving an ultrafilter inside a set

Let `K` be a countable elementary submodel which contains the relations of being far, the list of
ultrafilters and the decreasing sequence. Let `y` be an ultrafilter of `K` which contains the first
`γ` sets of the sequence and is inside `W` for the relation `R`, where `R` and `W` are in `K`. If
`y` is inside a set `G` of the model for `R`, then `K` contains an ultrafilter `y'` with the first
`γ` sets of the sequence and a subset `W'` of `W` such that `y'` is inside `W'` and some
intersection of `W'` with one of the first `γ` sets of the sequence is almost contained in `G`. The
set `G` need not belong to `K`: a countable family in `K` describes all sets around `y`.

The same family describes the sets around `y` for the image of `R` under an isomorphism of `K` with
another submodel, since such an isomorphism fixes sets of natural numbers and countable ordinals. So
the statement also holds if `y` is inside `G` for the image of `R`. This is formulated for a map `σ`
on relations, which is either the identity or such an isomorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {C G K K₁ K₂ P R W α γ θ h w y : ZFSet.{u}} {σ : ZFSet.{u} → ZFSet.{u}}

/-- A countable elementary submodel which contains the parameters. -/
structure ParModel (V : Set ZFSet.{u}) [TransitiveModel V] (θ K E k B : ZFSet.{u}) : Prop
    extends Model V θ K where
  /-- The set of relations belongs to the submodel. -/
  rels : E ∈ K
  /-- The list of ultrafilters belongs to the submodel. -/
  list : k ∈ K
  /-- The decreasing sequence belongs to the submodel. -/
  seq : B ∈ K
  /-- The set of sets of natural numbers belongs to the submodel. -/
  real : realsIn V ∈ K

/-- The map `σ` sends relations of the submodel to relations, preserves inclusions, and countable
families of the submodel which describe the sets around an ultrafilter for `R` do so for `σ R`. -/
structure Side (V : Set ZFSet.{u}) [TransitiveModel V] (E k B K : ZFSet.{u})
    (σ : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- The images are relations of the family. -/
  mem : ∀ R ∈ E, R ∈ K → σ R ∈ E
  /-- The map preserves inclusions. -/
  mono : ∀ R ∈ E, R ∈ K → ∀ Q ∈ E, Q ∈ K → Q ⊆ R → σ Q ⊆ σ R
  /-- Families which describe the sets around an ultrafilter do so for the image. -/
  covers : ∀ R ∈ E, R ∈ K → ∀ γ ∈ Model.height V K, ∀ y ∈ Model.height V K, ∀ C ∈ K,
    C ⊆ realsIn V → IsCountableIn V C → Covers V R k B γ y C → Covers V (σ R) k B γ y C

theorem Side.id : Side V E k B K id :=
  ⟨fun _ h _ ↦ h, fun _ _ _ _ _ _ h ↦ h, fun _ _ _ _ _ _ _ _ _ _ _ h ↦ h⟩

/-! ### Bounded formulas -/

/-- The bounded formula for being inside a set. -/
@[expose] def InsideB (P w R k y X : ZFSet.{u}) : Prop :=
  ∃ F ∈ P, ZFSet.pair y F ∈ k ∧ ∃ D ∈ P, (∀ n ∈ w, (n ∈ D → n ∉ X) ∧ (n ∉ X → n ∈ D)) ∧
    ZFSet.pair D F ∈ R

/-- The bounded formula for the intersection of `O` with a set of the sequence. -/
private def AlmostB (P w B γ O X : ZFSet.{u}) : Prop :=
  ∃ α ∈ γ, ∃ b ∈ P, ZFSet.pair α b ∈ B ∧ ∃ N ∈ w, ∀ n ∈ O, n ∈ b → N ∈ n → n ∈ X

private theorem JointSetting.almostB_iff (S : JointSetting V E Z k B) {O X : ZFSet.{u}}
    (hγ : γ ∈ aleph1In V) : AlmostB (realsIn V) ZFSet.omega B γ O X ↔
      ∃ α ∈ γ, AlmostSubset (O ∩ apply B α) X := by
  obtain ⟨R, hR⟩ := S.rels_nonempty
  have T := S.setting R hR
  have hF := isFunction_of_isFunc T.seq_func
  refine exists_congr fun α ↦ and_congr_right fun hα ↦ ?_
  have hα' := isOrdinal_aleph1In.isTransitive _ hγ hα
  constructor
  · rintro ⟨b, -, h, N, hN, h'⟩
    rw [apply_eq_of_mem hF h]
    exact ⟨N, hN, fun n hn hNn ↦
      h' n (ZFSet.mem_inter.mp hn).1 (ZFSet.mem_inter.mp hn).2 hNn⟩
  · rintro ⟨N, hN, h⟩
    exact ⟨_, T.seq_reals hα', pair_apply_mem hF ((dom_eq_of_isFunc T.seq_func).symm ▸ hα'), N, hN,
      fun n hn hb hNn ↦ h n (ZFSet.mem_inter.mpr ⟨hn, hb⟩) hNn⟩

/-- The bounded formula for a family describing the sets around an ultrafilter. -/
private def CoversB (P w R k B γ y C : ZFSet.{u}) : Prop :=
  ∀ X ∈ P, InsideB P w R k y X → ∃ O ∈ C, AlmostB P w B γ O X

private theorem JointSetting.coversB_iff (S : JointSetting V E Z k B) (hγ : γ ∈ aleph1In V) :
    CoversB (realsIn V) ZFSet.omega R k B γ y C ↔ Covers V R k B γ y C :=
  forall₂_congr fun _ hX ↦ imp_congr (Setting.inside_iff hX).symm
    (exists_congr fun _ ↦ and_congr_right fun _ ↦ S.almostB_iff hγ)

/-! ### The isomorphism -/

private theorem pureDelta0_coversB : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    CoversB (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  unfold CoversB InsideB AlmostB
  refine .ball 0 (.imp (.bex 1 (.and (.pair_mem 8 0 5) (.bex 2 (.and (.ball 4 (.and
    (.imp (.mem 0 1) (.not (.mem 0 3))) (.imp (.not (.mem 0 3)) (.mem 0 1))))
      (.pair_mem 0 1 5))))) (.bex 8 (.bex 7 (.bex 3 (.and (.pair_mem 1 0 8)
        (.bex 5 (.ball 3 (.imp (.mem 0 2) (.imp (.mem 1 0) (.mem 0 5))))))))))

/-- An isomorphism of submodels which maps relations in the family to relations in the family
satisfies the conditions on `σ`. -/
theorem JointSetting.side_iso (S : JointSetting V E Z k B) (H : IsoPair V θ K₁ K₂ h)
    (hK : ParModel V θ K₁ E k B) (hE : apply h E = E) (hk : apply h k = k) (hB : apply h B = B)
    (hP : apply h (realsIn V) = realsIn V) : Side V E k B K₁ (apply h) := by
  have hfix {x} (hx : x ∈ aleph1In V) (hxK : x ∈ K₁) : apply h x = x :=
    H.fix hxK (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hx)
  have hω := hK.omega_mem hK.rels
  have h1 := isOrdinal_aleph1In.isTransitive _ (omega_mem_aleph1In (M := V))
  have hfω : apply h ZFSet.omega = ZFSet.omega := hfix omega_mem_aleph1In hω
  refine ⟨fun R hR hRK ↦ hE ▸ (H.mem_iff hRK hK.rels).mp hR, fun R _ hRK Q _ hQK hs ↦ ?_,
    fun R hR hRK γ hγ y hy C hC hCs hCc hcov ↦ ?_⟩
  · exact (H.transfer_list (PureDelta0.subset 0 1) [Q, R] (by simp [hQK, hRK]) hQK).mp hs
  · obtain ⟨hγK, hγ⟩ := ZFSet.mem_inter.mp hγ
    obtain ⟨hyK, hy⟩ := ZFSet.mem_inter.mp hy
    have hCi : apply h C = C := by
      have hf {x} (hx : x ∈ C) : apply h x = x :=
        H.fix (hK.countable_subset hC hCc hx) (subset_mem_heredCardLtIn_of_mem aleph1In_mem
          isCardinalIn_aleph1In (mem_reals.mp (hCs hx)).1 (ordinal_mem_heredCardLtIn aleph1In_mem
            isCardinalIn_aleph1In omega_mem_aleph1In) (sub_omega (hCs hx)))
      ext x
      rw [H.mem_image hC hCc]
      exact ⟨fun ⟨z, hz, he⟩ ↦ he ▸ (hf hz).symm ▸ hz, fun hx ↦ ⟨x, hx, hf hx⟩⟩
    have := (H.transfer_list pureDelta0_coversB
      [realsIn V, ZFSet.omega, R, k, B, γ, y, C] (by
        simp [hK.real, hω, hRK, hK.list, hK.seq, hγK, hyK, hC]) hC).mp ((S.coversB_iff hγ).mpr hcov)
    simp only [List.map_cons, List.map_nil, hP, hfω, hk, hB, hfix hγ hγK, hfix hy hyK, hCi] at this
    exact (S.coversB_iff hγ).mp this

/-! ### Moving an ultrafilter -/

/-- The submodel contains a countable family which describes the sets around an ultrafilter. -/
private theorem JointSetting.exists_family_model (S : JointSetting V E Z k B)
    (hK : ParModel V θ K E k B) (hR : R ∈ E) (hF : NoFree V R) (hRK : R ∈ K)
    (hγ : γ ∈ Model.height V K) (h0 : ∅ ∈ γ) (hy : y ∈ Model.height V K)
    (hyB : ∀ ζ ∈ γ, In k y (apply B ζ)) (hW : W ∈ realsIn V) (hWK : W ∈ K)
    (hyW : Inside V R k y W) :
    ∃ C ∈ K, C ⊆ realsIn V ∧ IsCountableIn V C ∧ Covers V R k B γ y C ∧ ∀ O ∈ C, O ⊆ W ∧
      ∃ y' ∈ Model.height V K, Inside V R k y' O ∧ ∀ ζ ∈ γ, In k y' (apply B ζ) := by
  have T := S.setting R hR
  have hM := hK.toModel
  have h1K := hM.aleph1 hRK
  have hω := hM.omega_mem hRK
  have hne : ∃ x, x ∈ K := ⟨R, hRK⟩
  have hPK := hK.real
  have hkK := hK.list
  have hBK := hK.seq
  obtain ⟨hγK, hγ⟩ := ZFSet.mem_inter.mp hγ
  obtain ⟨hyK, hy⟩ := ZFSet.mem_inter.mp hy
  have hζ {ζ} (h : ζ ∈ γ) : ζ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hγ h
  have hP := realsIn_mem (V := V)
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨C, hC, hCs, ⟨j, hj, hjf, hji⟩, hCg, hcov⟩ := T.exists_family hF hγ h0 hy hyB hW hyW
  let R₁ (O y' : ZFSet.{u}) : Prop := InsideB (realsIn V) ZFSet.omega R k y' O ∧
    ∀ ζ ∈ γ, ∃ b ∈ realsIn V, ZFSet.pair ζ b ∈ B ∧ ZFSet.pair y' b ∈ k
  let R₂ (g : ZFSet.{u}) : Prop := (∀ z ∈ g, z ∈ ZFSet.prod ZFSet.omega (realsIn V)) ∧
    (∀ n ∈ ZFSet.omega.{u}, ∀ O ∈ realsIn V, ∀ O' ∈ realsIn V,
      ZFSet.pair n O ∈ g → ZFSet.pair n O' ∈ g → O = O') ∧
    (∀ n ∈ ZFSet.omega.{u}, ∀ O ∈ realsIn V, ZFSet.pair n O ∈ g →
      (∀ m ∈ O, m ∈ W) ∧ ∃ y' ∈ aleph1In V, R₁ O y') ∧
    ∀ X ∈ realsIn V, InsideB (realsIn V) ZFSet.omega R k y X → ∃ n ∈ ZFSet.omega.{u},
    ∃ O ∈ realsIn V,
      ZFSet.pair n O ∈ g ∧ AlmostB (realsIn V) ZFSet.omega B γ O X
  let g₀ := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ O ∈ C, z = ZFSet.pair n O ∧
    ZFSet.pair O n ∈ j) (ZFSet.prod ZFSet.omega (realsIn V))
  have hg₀ : g₀ ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hωV hP)
  have hgm {n O} : ZFSet.pair n O ∈ g₀ ↔ O ∈ C ∧ ZFSet.pair O n ∈ j := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, n', -, q', hq, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hq, h⟩
    · rintro ⟨hq, h⟩
      have hn := (ZFSet.pair_mem_prod.mp (hjf.1 h)).2
      exact ⟨⟨hn, hCs hq⟩, n, hn, O, hq, rfl, h⟩
  have hprod := Model.prod_mem hM hω hPK
  obtain ⟨g, hgK, hgs, hgu, hgO, hgc⟩ := exists_mem_model hM hprod (R := R₂)
    (by unfold R₂ R₁ InsideB AlmostB; bdef hne) hg₀ ZFSet.sep_subset
    ⟨fun z hz ↦ ZFSet.sep_subset hz, fun n hn O _ O' _ h h' ↦ by
      obtain ⟨h1, h2⟩ := hgm.mp h
      obtain ⟨h3, h4⟩ := hgm.mp h'
      exact hji O h1 O' h3 n hn h2 h4, fun n _ O hO h ↦ by
      obtain ⟨⟨F, hF, hOF, hm⟩, hOW⟩ := hCg O (hgm.mp h).1
      obtain ⟨y', hy', hy'F, hy'B⟩ := T.exists_point hγ h0 hF hm
      exact ⟨fun m hm ↦ hOW hm, y', hy', (Setting.inside_iff hO).mp ⟨F, hF, hy'F, hOF⟩,
        fun ζ h ↦ (T.in_apply_iff (hζ h)).mp (hy'B ζ h)⟩, fun X hX h ↦ by
      obtain ⟨O, hO, h'⟩ := hcov X hX ((Setting.inside_iff hX).mpr h)
      obtain ⟨n, hn, -⟩ := hjf.2 O hO
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hjf.1 hn)).2, O, hCs hO, hgm.mpr ⟨hO, hn⟩,
        (S.almostB_iff hγ).mpr h'⟩⟩
  have hgV := hM.trans hgK
  have hC'K := sep_mem_model hM hPK (R := fun O ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n O ∈ g)
    (by bdef hne)
  set C' := ZFSet.sep (fun O ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n O ∈ g) (realsIn V)
  have hC'c : IsCountableIn V C' := by
    refine CccPrecaliber.isCountableIn_biUnion hωV hP isCountableIn_omega
      (R := fun n O ↦ ZFSet.pair n O ∈ g) (by zfdef) fun n hn ↦ ?_
    rcases ZFSet.eq_empty_or_nonempty (ZFSet.sep (fun O ↦ ZFSet.pair n O ∈ g) (realsIn V)) with
      h | ⟨O, hO⟩
    · exact h ▸ isCountableIn_empty
    · obtain ⟨hO, h⟩ := ZFSet.mem_sep.mp hO
      have hs := isCountableIn_singleton (trans hP hO)
      have he : ZFSet.sep (fun O ↦ ZFSet.pair n O ∈ g) (realsIn V) = {O} := by
        ext O'
        rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        exact ⟨fun h' ↦ hgu n hn O' h'.1 O hO h'.2 h, fun h' ↦ h' ▸ ⟨hO, h⟩⟩
      exact he ▸ hs
  refine ⟨C', hC'K, ZFSet.sep_subset, hC'c, fun X hX h ↦ ?_, fun O hO ↦ ?_⟩
  · obtain ⟨n, hn, O, hO, hnO, h⟩ := hgc X hX ((Setting.inside_iff hX).mp h)
    exact ⟨O, ZFSet.mem_sep.mpr ⟨hO, n, hn, hnO⟩, (S.almostB_iff hγ).mp h⟩
  · have hOK := hM.countable_subset hC'K hC'c hO
    obtain ⟨hO, n, hn, hnO⟩ := ZFSet.mem_sep.mp hO
    obtain ⟨hOW, y', hy', h⟩ := hgO n hn O hO hnO
    obtain ⟨y', hy'K, h⟩ := hM.pick (sep_mem_model hM h1K (R := R₁ O)
      (by unfold R₁ InsideB; bdef hne)) ⟨y', ZFSet.mem_sep.mpr ⟨hy', h⟩⟩
    obtain ⟨hy', h, h'⟩ := ZFSet.mem_sep.mp h
    exact ⟨fun m hm ↦ hOW m hm, y', ZFSet.mem_inter.mpr ⟨hy'K, hy'⟩, (Setting.inside_iff hO).mpr h,
      fun ζ hz ↦ (T.in_apply_iff (hζ hz)).mpr (h' ζ hz)⟩

/-- **Moving an ultrafilter.** Let `y` be an ultrafilter of the submodel which contains the first
`γ` sets of the sequence and is inside the set `W` of the submodel for `R`. If it is inside `G` for
the relation `σ R`, then the submodel contains an ultrafilter `y'` with the first `γ` sets and a
subset `W'` of `W` such that `y'` is inside `W'` for `R` and `W'` is almost contained in `G` on some
set of the sequence. -/
theorem JointSetting.exists_shift (S : JointSetting V E Z k B) (hσ : Side V E k B K σ)
    (hK : ParModel V θ K E k B) (hR : R ∈ E) (hF : NoFree V R) (hRK : R ∈ K)
    (hγ : γ ∈ Model.height V K) (hα : α ∈ γ) (hy : y ∈ Model.height V K)
    (hyB : ∀ ζ ∈ γ, In k y (apply B ζ)) (hW : W ∈ realsIn V) (hWK : W ∈ K)
    (hyW : Inside V R k y W) (hG : G ∈ realsIn V) (hyG : Inside V (σ R) k y G) :
    ∃ y' ∈ Model.height V K, ∃ α' ∈ γ, ∃ W' ∈ realsIn V, W' ∈ K ∧ W' ⊆ W ∧ α ⊆ α' ∧
      (∀ ζ ∈ γ, In k y' (apply B ζ)) ∧ Inside V R k y' W' ∧
        AlmostSubset (W' ∩ apply B α') G := by
  obtain ⟨hγK, hγ1⟩ := ZFSet.mem_inter.mp hγ
  have ho := isOrdinal_aleph1In.mem hγ1
  have h0 : ∅ ∈ γ := zero_mem_of_mem hγ1 hα
  obtain ⟨C, hC, hCs, hCc, hcov, hg⟩ := S.exists_family_model hK hR hF hRK hγ h0 hy hyB hW hWK hyW
  obtain ⟨O, hO, α₁, hα₁, h⟩ := hσ.covers R hR hRK γ hγ y hy C hC hCs hCc hcov G hG hyG
  obtain ⟨hOW, y', hy', hin, hB⟩ := hg O hO
  have hm := union_mem_of_isOrdinal ho hα hα₁
  have hw {ζ} (h : ζ ∈ γ) : ζ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive _ hγ1 h
  have hi := inter_reals (hCs hO) (S.seq_reals (hw hm))
  refine ⟨y', hy', _, hm, O, hCs hO, hK.countable_subset hC hCc hO, hOW,
    fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hB, hin, AlmostSubset.trans ?_ h (sub_omega hi)⟩
  exact (AlmostSubset.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).1).inter
    ((AlmostSubset.of_subset fun _ h ↦ (ZFSet.mem_inter.mp h).2).trans
      (S.seq_le (hw hm) (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (hw hα₁)) (sub_omega hi))
        (sub_omega hi)

end TopologyByExample.Forcing.FarRelationRows.Joint
