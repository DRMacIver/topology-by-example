/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreePoset.Iso
public import TopologyByExample.Forcing.CountableTightness.Zones
import TopologyByExample.Forcing.Precaliber.Toolkit

/-!
# Isomorphic submodels

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the set of
conditions. Then it fixes the parameters of the poset, and all countable ordinals in `K₁`. So the
space with index `i` and the space with index `h i` agree on the countable ordinals of the
submodels, and an index which belongs to both submodels is fixed. The image of a condition has the
same points at the index `h i` as the condition at the index `i`. In the same way a zone in the
first submodel is moved to a zone in the second submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration
open FarRelationRows (sup ht pro fst_pair snd_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K₁ K₂ T T' ζ b d f h i j k p s x y γ θ : ZFSet.{u}}

/-- An isomorphism of submodels which fixes the parameters. -/
structure Fixes (V : Set ZFSet.{u}) [TransitiveModel V] (X U A θ K₁ K₂ h : ZFSet.{u}) : Prop where
  iso : IsoPair V θ K₁ K₂ h
  index_mem : X ∈ K₁
  open_mem : U ∈ K₁
  closed_mem : A ∈ K₁
  index : apply h X = X
  opens : apply h U = U
  closeds : apply h A = A

/-- An isomorphism which fixes the set of conditions fixes the parameters, and it maps conditions
to conditions. -/
theorem fixes_of_conds (H : IsoPair V θ K₁ K₂ h) (hP : conds V X U A ∈ K₁)
    (hh : apply h (conds V X U A) = conds V X U A) (hp : p ∈ conds V X U A) (hpK : p ∈ K₁) :
    Fixes V X U A θ K₁ K₂ h ∧ apply h p ∈ conds V X U A ∧ sup (apply h p) = apply h (sup p) ∧
      ht (apply h p) = apply h (ht p) ∧ pro (apply h p) = apply h (pro p) := by
  have hK := H.model₁
  have hq := hh ▸ (H.mem_iff hpK hP).mp hp
  obtain ⟨⟨h1, h2, h3⟩, hpa, hs, hb, hf⟩ := Spaces.pars_mem_model hK hp hpK
  have he : apply h p = ZFSet.pair (ZFSet.pair (apply h (sup p)) (ZFSet.pair (apply h (ht p))
      (apply h (pro p)))) (apply h (pars X U A)) := by
    conv_lhs => rw [eq_mk hp, cond]
    rw [H.map_pair (hK.pair hs (hK.pair hb hf)) hpa, H.map_pair hs (hK.pair hb hf),
      H.map_pair hb hf]
  have hpars : apply h (pars X U A) = pars X U A :=
    (ZFSet.pair_inj.mp (he.symm.trans (eq_mk hq))).2
  have hx := hpars
  rw [pars, H.map_pair h1 (hK.pair h2 h3), H.map_pair h2 h3, ZFSet.pair_inj, ZFSet.pair_inj] at hx
  refine ⟨⟨H, h1, h2, h3, hx.1, hx.2.1, hx.2.2⟩, hq, ?_, ?_, ?_⟩
  · rw [he, sup, fst_pair, fst_pair]
  · rw [he, ht, fst_pair, snd_pair, fst_pair]
  · rw [he, pro, fst_pair, snd_pair, snd_pair]

/-- The image of a set of pairs of an index and a point: `h` is applied to the indices. -/
def mv (V : Set ZFSet.{u}) [TransitiveModel V] (X h T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ i ∈ X, ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ T ∧ e = ZFSet.pair (apply h i) x)
    (cells V X)

theorem pair_mem_mv : ZFSet.pair j x ∈ mv V X h T ↔ j ∈ X ∧ x ∈ aleph1In V ∧
    ∃ i ∈ X, ZFSet.pair i x ∈ T ∧ apply h i = j := by
  rw [mv, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun hx ↦ ⟨?_, ?_⟩
  · rintro ⟨i, hi, x', -, h1, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨i, hi, h1, rfl⟩
  · rintro ⟨i, hi, h1, rfl⟩
    exact ⟨i, hi, x, hx, h1, rfl⟩

theorem mv_mem (hX : X ∈ V) (hh : h ∈ V) (hT : T ∈ V) :
    mv V X h T ∈ powersetIn V (cells V X) := by
  have h1 := aleph1In_mem (M := V)
  have hC := cells_mem (V := V) hX
  refine (mem_powersetIn hC).mpr ⟨sep_mem_of_definable ?_ hC, ZFSet.sep_subset⟩
  zfdef [FarRelationRows.definable_apply hh]
  exact fun _ ↦ apply_mem hh

theorem definable_mv (hX : X ∈ V) (hh : h ∈ V) :
    Definable2 V fun y T : ZFSet.{u} ↦ y = mv V X h T := by
  have h1 := aleph1In_mem (M := V)
  have hC := cells_mem (V := V) hX
  have hd : Definable2 V fun y T : ZFSet.{u} ↦ (∀ e ∈ y, e ∈ cells V X ∧ ∃ i ∈ X,
      ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ T ∧ e = ZFSet.pair (apply h i) x) ∧
        ∀ e ∈ cells V X, (∃ i ∈ X, ∃ x ∈ aleph1In V, ZFSet.pair i x ∈ T ∧
          e = ZFSet.pair (apply h i) x) → e ∈ y := by
    zfdef [FarRelationRows.definable_apply hh] <;> exact fun _ ↦ apply_mem hh
  refine hd.of_iff fun ρ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun e ↦ ?_, fun he ↦ ?_⟩
  · exact ⟨fun h ↦ ZFSet.mem_sep.mpr (h1 e h), fun h ↦
      h2 e (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h).2⟩
  · change ρ 0 = _ at he
    exact ⟨fun e h ↦ ZFSet.mem_sep.mp (he ▸ h), fun e h h' ↦ he ▸ ZFSet.mem_sep.mpr ⟨h, h'⟩⟩

namespace Fixes

variable (F : Fixes V X U A θ K₁ K₂ h)

include F

theorem symm : ∃ i, Fixes V X U A θ K₂ K₁ i ∧ ∀ x ∈ K₁, apply i (apply h x) = x := by
  obtain ⟨i, H, hi⟩ := F.iso.symm
  have h1 {x} (hx : x ∈ K₁) (he : apply h x = x) : x ∈ K₂ ∧ apply i x = x :=
    ⟨he ▸ F.iso.image hx, by conv_lhs => rw [← he, hi x hx]⟩
  exact ⟨i, ⟨H, (h1 F.index_mem F.index).1, (h1 F.open_mem F.opens).1,
    (h1 F.closed_mem F.closeds).1, (h1 F.index_mem F.index).2, (h1 F.open_mem F.opens).2,
    (h1 F.closed_mem F.closeds).2⟩, hi⟩

/-- Countable ordinals are fixed. -/
theorem fix (hx : x ∈ aleph1In V) (hxK : x ∈ K₁) : x ∈ K₂ ∧ apply h x = x := by
  have h1 := ordinal_mem_heredCardLtIn (M := V) aleph1In_mem isCardinalIn_aleph1In hx
  exact ⟨F.iso.mem_right hxK h1, F.iso.fix hxK h1⟩

theorem fix' (hx : x ∈ aleph1In V) (hxK : x ∈ K₂) : x ∈ K₁ :=
  F.iso.mem_left hxK (ordinal_mem_heredCardLtIn (M := V) aleph1In_mem isCardinalIn_aleph1In hx)

theorem map_index (hi : i ∈ K₁) : i ∈ X ↔ apply h i ∈ X := by
  have := F.iso.mem_iff hi F.index_mem
  rwa [F.index] at this

theorem map_pair_right (hi : i ∈ K₁) (hx : x ∈ aleph1In V) (hxK : x ∈ K₁) :
    apply h (ZFSet.pair i x) = ZFSet.pair (apply h i) x := by
  rw [F.iso.map_pair hi hxK, (F.fix hx hxK).2]

private theorem map_table {B : ZFSet.{u}} (hB : B ∈ K₁) (hBh : apply h B = B) (hi : i ∈ K₁)
    (hγ : γ ∈ aleph1In V) (hγK : γ ∈ K₁) (hx : x ∈ aleph1In V) (hxK : x ∈ K₁) :
    At B i γ x ↔ At B (apply h i) γ x := by
  have hK := F.iso.model₁
  have := F.iso.mem_iff (hK.pair hi (hK.pair hγK hxK)) hB
  rwa [hBh, F.iso.map_pair hi (hK.pair hγK hxK), F.iso.map_pair hγK hxK, (F.fix hγ hγK).2,
    (F.fix hx hxK).2] at this

/-- The spaces with the indices `i` and `h i` agree on the submodel. -/
theorem map_at (hi : i ∈ K₁) (hγ : γ ∈ aleph1In V) (hγK : γ ∈ K₁) (hx : x ∈ aleph1In V)
    (hxK : x ∈ K₁) : (At U i γ x ↔ At U (apply h i) γ x) ∧
      (At A i γ x ↔ At A (apply h i) γ x) :=
  ⟨F.map_table F.open_mem F.opens hi hγ hγK hx hxK,
    F.map_table F.closed_mem F.closeds hi hγ hγK hx hxK⟩

/-- **Common indices are fixed.** -/
theorem index_eq (S : Tame V X U A) (hi : i ∈ X) (h1 : i ∈ K₁) (h2 : i ∈ K₂) :
    apply h i = i := by
  have hK := F.iso.model₂
  have hne : ∃ x, x ∈ K₂ := ⟨i, h2⟩
  have hω := hK.aleph1 h2
  have hi' := F.iso.image h1
  have key {B : ZFSet.{u}} (hB : B ∈ K₂) (hBe : ∀ γ ∈ aleph1In V, γ ∈ K₁ → ∀ x ∈ aleph1In V,
      x ∈ K₁ → (At B i γ x ↔ At B (apply h i) γ x)) :
      ∀ γ ∈ aleph1In V, ∀ x ∈ aleph1In V, At B (apply h i) γ x ↔ At B i γ x := by
    by_contra! hno
    obtain ⟨γ, hγ, x, hx, hn⟩ := hno
    let R (γ x : ZFSet.{u}) : Prop := ¬ ((ZFSet.pair i (ZFSet.pair γ x) ∈ B →
      ZFSet.pair (apply h i) (ZFSet.pair γ x) ∈ B) ∧
        (ZFSet.pair (apply h i) (ZFSet.pair γ x) ∈ B → ZFSet.pair i (ZFSet.pair γ x) ∈ B))
    have hn' : R γ x := fun h' ↦ by
      have h3 : At B (apply h i) γ x ↔ At B i γ x := ⟨h'.2, h'.1⟩
      tauto
    obtain ⟨γ', hγ'K, hγ'⟩ := hK.pick (sep_mem_model hK hω (R := fun γ ↦ ∃ x ∈ aleph1In V, R γ x)
      (by unfold R; bdef hne)) ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, x, hx, hn'⟩⟩
    obtain ⟨hγ', x', hx', hn''⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨y, hyK, hy⟩ := hK.pick (sep_mem_model hK hω (R := R γ') (by unfold R; bdef hne))
      ⟨x', ZFSet.mem_sep.mpr ⟨hx', hn''⟩⟩
    obtain ⟨hy, hR⟩ := ZFSet.mem_sep.mp hy
    have h3 := hBe γ' hγ' (F.fix' hγ' hγ'K) y hy (F.fix' hy hyK)
    exact hR ⟨h3.1, h3.2⟩
  have hU2 : U ∈ K₂ := F.opens ▸ F.iso.image F.open_mem
  have hA2 : A ∈ K₂ := F.closeds ▸ F.iso.image F.closed_mem
  refine S.ext _ ((F.map_index h1).mp hi) _ hi fun γ hγ x hx ↦ ⟨?_, ?_⟩
  · exact key hU2 (fun γ hγ hγK x hx hxK ↦ (F.map_at h1 hγ hγK hx hxK).1) γ hγ x hx
  · exact key hA2 (fun γ hγ hγK x hx hxK ↦ (F.map_at h1 hγ hγK hx hxK).2) γ hγ x hx

/-- The members of the image of a countable set of pairs. -/
theorem mem_map (hX : X ∈ V) (hs : s ∈ ctbl V (cells V X)) (hsK : s ∈ K₁) :
    ZFSet.pair j x ∈ apply h s ↔ ∃ i ∈ K₁, i ∈ X ∧ ZFSet.pair i x ∈ s ∧ apply h i = j := by
  obtain ⟨-, hs1, hsc⟩ := (mem_ctbl (cells_mem hX)).mp hs
  have hsub := F.iso.model₁.countable_subset hsK hsc
  rw [F.iso.mem_image hsK hsc]
  constructor
  · rintro ⟨e, he, heq⟩
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs1 he)
    obtain ⟨hiK, hyK⟩ := F.iso.model₁.unpair (hsub he)
    rw [F.map_pair_right hiK hy hyK] at heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨i, hiK, hi, he, rfl⟩
  · rintro ⟨i, hiK, -, hix, rfl⟩
    exact ⟨_, hix, F.map_pair_right hiK (ZFSet.pair_mem_prod.mp (hs1 hix)).2
      (F.iso.model₁.unpair (hsub hix)).2⟩

/-- The image of a box in the submodel. -/
private theorem map_box (hX : X ∈ V) (hb : b ∈ boxes V X) (hbK : b ∈ K₁) :
    apply h b ∈ boxes V X ∧ ∀ j x, ZFSet.pair j x ∈ apply h b ↔
      ∃ i ∈ K₁, i ∈ X ∧ ZFSet.pair i x ∈ b ∧ apply h i = j := by
  obtain ⟨hs, hf⟩ := (mem_boxes hX).mp hb
  have hbV := TransitiveModel.trans (boxes_mem hX) hb
  have hc := CccPrecaliber.isCountableIn_of_finite hbV hf
  have hm {j x} := F.mem_map (j := j) (x := x) hX ((mem_ctbl (cells_mem hX)).mpr ⟨hbV, hs, hc⟩) hbK
  refine ⟨(mem_boxes hX).mpr ⟨fun e he ↦ ?_, (hf.image (apply h)).subset fun e he ↦ ?_⟩,
    fun _ _ ↦ hm⟩
  · obtain ⟨e', he', rfl⟩ := (F.iso.mem_image hbK hc).mp he
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs he')
    obtain ⟨hiK, hyK⟩ := F.iso.model₁.unpair (F.iso.model₁.countable_subset hbK hc he')
    rw [F.map_pair_right hiK hy hyK]
    exact ZFSet.pair_mem_prod.mpr ⟨(F.map_index hiK).mp hi, hy⟩
  · exact (F.iso.mem_image hbK hc).mp he

/-- The heights serve for both submodels. -/
theorem heights (Z : Heights V K₁ ζ) : Heights V K₂ ζ :=
  ⟨Z.mem, Z.func, Z.lim, fun k hk ↦ (F.fix (Z.aleph1 hk) (Z.model k hk)).1,
    fun y hy hyK ↦ Z.late y hy (F.fix' hy hyK)⟩

/-- **Zones are mapped to zones.** -/
theorem map_good (S : Tame V X U A) (Z : Heights V K₁ ζ) (hT : Good V X U A K₁ ζ T) :
    Good V X U A K₂ ζ (mv V X h T) := by
  have hX := S.index_mem
  have H := F.iso
  have hK := H.model₁
  have hh := H.map_mem
  have hK₁V := H.left.1
  have hω1 := hK.aleph1 F.index_mem
  have hne : ∃ x, x ∈ K₁ := ⟨X, F.index_mem⟩
  have hUK := F.open_mem
  have hAK := F.closed_mem
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  obtain ⟨v, hv, hvK, W, hW, hWt, hTm⟩ := hT
  have hWV := ((mem_trips hX).mp hW).1
  obtain ⟨hvX, hvf⟩ := (mem_finSubsetsIn_iff hX).mp hv
  have hvK' : v ∈ K₁ := hK.finite_mem F.index_mem hvf fun _ h ↦ hvK h
  have hvc := CccPrecaliber.isCountableIn_of_finite (hK.trans hvK') hvf
  have hvm {j} : j ∈ apply h v ↔ ∃ i ∈ v, apply h i = j := H.mem_image hvK' hvc
  have hvi {i} (hi : i ∈ K₁) : apply h i ∈ apply h v ↔ i ∈ v := (H.mem_iff hi hvK').symm
  have hv' : apply h v ∈ b3FinSubsetsIn V X := by
    refine (mem_finSubsetsIn_iff hX).mpr ⟨fun j hj ↦ ?_, (hvf.image (apply h)).subset fun j hj ↦
      hvm.mp hj⟩
    obtain ⟨i, hi, rfl⟩ := hvm.mp hj
    exact (F.map_index (hvK hi)).mp (hvX hi)
  obtain ⟨W', hW', hm⟩ := exists_trips hX (R := fun k d y ↦ ∃ b ∈ boxes V X,
    ZFSet.pair k (ZFSet.pair b y) ∈ W ∧ ZFSet.pair b d ∈ h) (by zfdef)
  have hW'' {k d y} (hk : k ∈ ZFSet.omega) (hd : d ∈ boxes V X) (hy : y ∈ aleph1In V) :
      ZFSet.pair k (ZFSet.pair d y) ∈ W' ↔ ∃ b ∈ boxes V X, b ∈ K₁ ∧
        ZFSet.pair k (ZFSet.pair b y) ∈ W ∧ apply h b = d := by
    rw [hm k hk d hd y hy]
    refine exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
    rw [H.pair_mem_iff]
    tauto
  refine ⟨_, hv', fun j hj ↦ ?_, W', hW', ⟨fun n hn ↦ ?_, fun k hk d hd y hy hkd ↦ ?_⟩,
    fun j hj x hx ↦ ?_⟩
  · obtain ⟨i, hi, rfl⟩ := hvm.mp hj
    exact H.image (hvK hi)
  · obtain ⟨k, hk, hnk, b, hb, y, hy, hbW⟩ := hWt.1 n hn
    obtain ⟨-, hbK, -⟩ := hWt.2 k hk b hb y hy hbW
    have hd := (F.map_box hX hb hbK).1
    exact ⟨k, hk, hnk, _, hd, y, hy, (hW'' hk hd hy).mpr ⟨b, hb, hbK, hbW, rfl⟩⟩
  · obtain ⟨b, hb, hbK, hbW, rfl⟩ := (hW'' hk hd hy).mp hkd
    obtain ⟨hbf, -, hbz⟩ := hWt.2 k hk b hb y hy hbW
    obtain ⟨-, hbm⟩ := F.map_box hX hb hbK
    refine ⟨⟨fun e he ↦ ?_, fun j hj ↦ ?_⟩, H.image hbK, fun z hz hkz ↦ ⟨(hbz z hz hkz).1,
      fun j hj γ hγ hjγ ↦ ?_⟩⟩
    · obtain ⟨j, hj, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp (((mem_boxes hX).mp hd).1 he)
      obtain ⟨i, hi, -, hib, rfl⟩ := (hbm _ _).mp he
      exact ZFSet.pair_mem_prod.mpr ⟨(hvi hi).mpr (ZFSet.pair_mem_prod.mp (hbf.1 hib)).1, hγ⟩
    · obtain ⟨i, hi, rfl⟩ := hvm.mp hj
      obtain ⟨γ, hγ, hu⟩ := hbf.2 i hi
      refine ⟨γ, (hbm _ _).mpr ⟨i, hvK hi, hvX hi, hγ, rfl⟩, fun γ' hγ' ↦ ?_⟩
      obtain ⟨i', hi', -, hib, he⟩ := (hbm _ _).mp hγ'
      obtain rfl := H.inj hi' (hvK hi) he
      exact hu γ' hib
    · obtain ⟨i, hi, hiX, hib, rfl⟩ := (hbm _ _).mp hjγ
      obtain ⟨x, hx, hxA, hxU⟩ := (hbz z hz hkz).2 i hiX γ hγ hib
      obtain rfl := (Z.pair_iff hk).mp hkz
      have hzK := Z.model k hk
      have hγK := (hK.unpair (hK.countable_subset hbK (CccPrecaliber.isCountableIn_of_finite
        (hK.trans hbK) ((mem_boxes hX).mp hb).2) hib)).2
      obtain ⟨x', hx'K, hx'⟩ := hK.pick (sep_mem_model hK hω1 (R := fun x ↦
        ZFSet.pair i (ZFSet.pair (apply ζ k) x) ∈ A ∧ ZFSet.pair i (ZFSet.pair γ x) ∈ U)
          (by bdef hne)) ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxA, hxU⟩⟩
      obtain ⟨hx', h3, h4⟩ := ZFSet.mem_sep.mp hx'
      exact ⟨x', hx', (F.map_at hi hz hzK hx' hx'K).2.mp h3, (F.map_at hi hγ hγK hx' hx'K).1.mp h4⟩
  · rw [pair_mem_mv]
    have hyK {k y} (hk : k ∈ ZFSet.omega) (hy : y ∈ apply ζ k) : y ∈ K₁ :=
      hK.countable_subset (Z.model k hk) (isCountableIn_of_mem_aleph1In (Z.aleph1 hk)) hy
    have hkey {i} (hi : i ∈ K₁) (hiX : i ∈ X) (hxK : x ∈ K₁) : ZoneAt V X U A v W i x ↔
        ZoneAt V X U A (apply h v) W' (apply h i) x := by
      unfold ZoneAt
      rw [hvi hi]
      refine forall_congr' fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
      have hat {b y} (hb : b ∈ boxes V X) (hy : y ∈ aleph1In V)
          (hbW : ZFSet.pair k (ZFSet.pair b y) ∈ W) :
          (At A i y x ∧ ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → At U i γ x) ↔
            At A (apply h i) y x ∧ ∀ γ ∈ aleph1In V, ZFSet.pair (apply h i) γ ∈ apply h b →
              At U (apply h i) γ x := by
        obtain ⟨-, hbK, hbz⟩ := hWt.2 k hk b hb y hy hbW
        have hy' := (hbz _ (Z.aleph1 hk) ((Z.pair_iff hk).mpr rfl)).1
        have hbs := hK.countable_subset hbK (CccPrecaliber.isCountableIn_of_finite
          (hK.trans hbK) ((mem_boxes hX).mp hb).2)
        rw [(F.map_at hi hy (hyK hk hy') hx hxK).2]
        refine and_congr_right fun _ ↦ forall₂_congr fun γ hγ ↦ ?_
        rw [(F.map_box hX hb hbK).2]
        constructor
        · rintro h3 ⟨i', hi', -, h4, he⟩
          obtain rfl := H.inj hi' hi he
          exact (F.map_at hi hγ (hK.unpair (hbs h4)).2 hx hxK).1.mp (h3 h4)
        · exact fun h3 h4 ↦ (F.map_at hi hγ (hK.unpair (hbs h4)).2 hx hxK).1.mpr
            (h3 ⟨i, hi, hiX, h4, rfl⟩)
      constructor
      · rintro ⟨b, hb, y, hy, hbW, h3⟩
        have hbK := (hWt.2 k hk b hb y hy hbW).2.1
        have hd := (F.map_box hX hb hbK).1
        exact ⟨_, hd, y, hy, (hW'' hk hd hy).mpr ⟨b, hb, hbK, hbW, rfl⟩, (hat hb hy hbW).mp h3⟩
      · rintro ⟨d, hd, y, hy, hdW, h3⟩
        obtain ⟨b, hb, -, hbW, rfl⟩ := (hW'' hk hd hy).mp hdW
        exact ⟨b, hb, y, hy, hbW, (hat hb hy hbW).mpr h3⟩
    constructor
    · rintro ⟨-, -, i, hiX, hix, rfl⟩
      obtain ⟨hi, hxK, h3⟩ := (hTm i hiX x hx).mp hix
      exact ⟨H.image hi, (F.fix hx hxK).1, (hkey hi hiX hxK).mp h3⟩
    · rintro ⟨hjK, hxK, h3⟩
      obtain ⟨i, hi, rfl⟩ := H.preimage hjK
      have hiX := (F.map_index hi).mpr hj
      have hxK := F.fix' hx hxK
      exact ⟨hj, hx, i, hiX, (hTm i hiX x hx).mpr ⟨hi, hxK, (hkey hi hiX hxK).mpr h3⟩, rfl⟩

/-- A smaller zone in the second submodel is the image of a smaller zone in the first one. -/
theorem exists_preimage (S : Tame V X U A) (Z : Heights V K₁ ζ) (hT : Good V X U A K₁ ζ T)
    (hT'V : T' ∈ V) (hT' : Good V X U A K₂ ζ T') (hs : ∀ i ∈ X, ∀ x ∈ aleph1In V,
      ZFSet.pair i x ∈ T' → ZFSet.pair i x ∈ mv V X h T) :
    ∃ T₁ ∈ powersetIn V (cells V X), Good V X U A K₁ ζ T₁ ∧ T₁ ⊆ T ∧ mv V X h T₁ ⊆ T' := by
  obtain ⟨g, G, hg⟩ := F.symm
  have hX := S.index_mem
  refine ⟨mv V X g T', mv_mem hX G.iso.map_mem hT'V, G.map_good S (F.heights Z) hT',
    fun e he ↦ ?_, fun e he ↦ ?_⟩
  · obtain ⟨i, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp he).1
    obtain ⟨-, -, j, hj, hjx, rfl⟩ := pair_mem_mv.mp he
    obtain ⟨-, -, i, hi, hix, rfl⟩ := pair_mem_mv.mp (hs j hj x hx hjx)
    obtain ⟨_, _, _, _, _, _, hTm⟩ := hT
    rwa [hg i ((hTm i hi x hx).mp hix).1]
  · obtain ⟨j, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp he).1
    obtain ⟨-, -, i, -, hix, rfl⟩ := pair_mem_mv.mp he
    obtain ⟨-, -, j, hj, hjx, rfl⟩ := pair_mem_mv.mp hix
    obtain ⟨-, -, a, ha, hax, rfl⟩ := pair_mem_mv.mp (hs j hj x hx hjx)
    obtain ⟨_, _, _, _, _, _, hTm⟩ := hT
    rwa [hg a ((hTm a ha x hx).mp hax).1]

end Fixes

end TopologyByExample.Forcing.SpacePromise
