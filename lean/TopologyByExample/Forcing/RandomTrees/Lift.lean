/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Step
public import TopologyByExample.Forcing.TreePoset.Iso
import TopologyByExample.Forcing.RandomTrees.Fix
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Good ideals and isomorphic submodels

Let `j` be an isomorphism of countable elementary submodels which fixes the set of conditions. It
maps good ideals to good ideals and fixes their countable members, so it moves only the first
component of a point. An ideal of the first submodel whose image is in the first submodel is fixed.

For all good ideals `I` of the first submodel we choose sets which belong to `I` and to its image
and which contain all members of `I` in the submodel modulo finite sets. For each promise of a
condition of the submodel there is a finite set such that the image of the promise keeps its room
if new points are taken from the chosen sets, outside the finite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K K₁ K₂ h i j k F I J L E Y D x y z w a b p S : ZFSet.{u}}

/-- The members of a good ideal are hereditarily countable. -/
theorem good_hered (hI : I ∈ goods V) : I ⊆ heredCardLtIn V (aleph1In V) := fun x hx ↦ by
  have hd := (mem_goods.mp hI).1
  exact mem_heredCardLtIn_of_subset aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (trans hd.mem hx) (fun a ha ↦ ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In
      (hd.subset x hx ha)) ⟨_, omega_mem_aleph1In, hd.countable x hx⟩

section
variable (H : IsoPair V θ K₁ K₂ h) (hP : idealConds V ∈ K₁)
  (hh : apply h (idealConds V) = idealConds V)
include H

/-- A good ideal of the first submodel whose image is a good ideal of the first submodel is
fixed. -/
theorem good_eq (hI : I ∈ goods V) (hIK : I ∈ K₁) (hJ : J ∈ goods V) (hJK : J ∈ K₁)
    (he : apply h I = J) : I = J :=
  H.eq_of_apply_mem hIK (good_hered hI) hJK (good_hered hJ) he

include hP hh

/-- The image of a good ideal is a good ideal. -/
theorem map_good (hI : I ∈ goods V) (hIK : I ∈ K₁) : apply h I ∈ goods V := by
  rw [mem_goods_iff] at hI ⊢
  have ht := H.transfer_list (pureDelta0_component true) [I, idealConds V] (by simp [hIK, hP]) hIK
  simp only [List.map_cons, List.map_nil, hh] at ht
  exact ht.mp hI

omit hP hh in
/-- The isomorphism moves only the first component of a point. -/
theorem map_point (hb : b ∈ points V) (hbK : b ∈ K₁) : ∃ I ∈ goods V, I ∈ K₁ ∧
    ∃ a ∈ aleph1In V, b = ZFSet.pair I a ∧ apply h b = ZFSet.pair (apply h I) a := by
  obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp hb
  obtain ⟨hIK, haK⟩ := H.model₁.unpair hbK
  exact ⟨I, hI, hIK, a, ha, rfl, by rw [H.map_pair hIK haK, H.fix haK
    (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In ha)]⟩

/-- The isomorphism maps conditions to conditions, component by component. -/
theorem map_idealCond (hp : ZFSet.pair x S ∈ idealConds V) (hpK : ZFSet.pair x S ∈ K₁) :
    apply h (ZFSet.pair x S) = ZFSet.pair (apply h x) (apply h S) ∧
      ZFSet.pair (apply h x) (apply h S) ∈ idealConds V := by
  obtain ⟨hx, hS⟩ := H.model₁.unpair hpK
  have he := H.map_pair hx hS
  exact ⟨he, he ▸ hh ▸ (H.mem_iff hpK hP).mp hp⟩

end

/-! ### Bounds for all ideals of the submodel -/

/-- A set of points whose sections belong to the ideals of the submodel and to their images, and
contain all members of the ideals in the submodel modulo finite sets. -/
structure IsBound (V : Set ZFSet.{u}) [TransitiveModel V] (K h L : ZFSet.{u})
    (k : ZFSet.{u} → ZFSet.{u}) : Prop where
  mem : ∀ I ∈ goods V, I ∈ K → k I ∈ I
  image : ∀ I ∈ goods V, I ∈ K → k I ∈ apply h I
  bound : ∀ I ∈ goods V, I ∈ K → ∀ z ∈ I, z ∈ K → Almost z (k I)
  iff : ∀ I ∈ goods V, I ∈ K → ∀ a, ZFSet.pair I a ∈ L ↔ a ∈ k I

/-- Bounds exist for each isomorphism which fixes the set of conditions. -/
theorem exists_isBound (H : IsoPair V θ K₁ K₂ h) (hP : idealConds V ∈ K₁)
    (hh : apply h (idealConds V) = idealConds V) : ∃ L ∈ V, ∃ k, IsBound V K₁ h L k := by
  have hW := aleph1In_mem (M := V)
  have hJ := goods_mem (V := V)
  have hC := ctbl_mem hW
  have hE := b3FinSubsetsIn_mem hW
  have hKV := H.left.1
  have hhV := H.map_mem
  have hD := inter_mem hKV hJ
  let R (I k : ZFSet.{u}) := k ∈ I ∧ (∀ J ∈ goods V, ZFSet.pair I J ∈ h → k ∈ J) ∧
    ∀ z ∈ I, z ∈ K₁ → ∃ e ∈ b3FinSubsetsIn V (aleph1In V), ∀ a ∈ z, a ∈ k ∨ a ∈ e
  have hR : Definable2 V R := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ∈ ρ 0 ∧
        (∀ J ∈ ρ 2, ZFSet.pair (ρ 0) J ∈ ρ 3 → ρ 1 ∈ J) ∧
          ∀ z ∈ ρ 0, z ∈ ρ 4 → ∃ e ∈ ρ 5, ∀ a ∈ z, a ∈ ρ 1 ∨ a ∈ e) :=
      (PureDelta0.mem 1 0).and ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
        (.mem 2 0))).and (.ball 0 ((PureDelta0.mem 0 5).imp (.bex 6 (.ball 1
          ((PureDelta0.mem 0 4).or (.mem 0 1)))))))
    exact (hR.toDefinable2 (M := V) [goods V, h, K₁, b3FinSubsetsIn V (aleph1In V)] (by
      simp [hJ, hhV, hKV, hE])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hD hC hR fun I hI ↦ by
    obtain ⟨hIK, hI⟩ := ZFSet.mem_inter.mp hI
    have hd := (mem_goods.mp hI).1
    have hd' := (mem_goods.mp (map_good H hP hh hI hIK)).1
    obtain ⟨u, hu, hub⟩ := hd.exists_bound H.model₁
    obtain ⟨v, hv, hvb⟩ := hd'.exists_bound H.model₂
    have huv := inter_mem (trans hd.mem hu) (trans hd'.mem hv)
    have hk := hd.down u hu _ huv fun a ha ↦ (ZFSet.mem_inter.mp ha).1
    refine ⟨u ∩ v, (mem_ctbl hW).mpr ⟨huv, hd.subset _ hk, hd.countable _ hk⟩, hk,
      fun J _ hIJ ↦ ?_, fun z hz hzK ↦ (almost_iff hW (hd.subset z hz)).mp ?_⟩
    · exact (H.pair_mem_iff.mp hIJ).2 ▸ hd'.down v hv _ huv fun a ha ↦ (ZFSet.mem_inter.mp ha).2
    · have hf := H.fix hzK (good_hered hI hz)
      have hz' : z ∈ apply h I := (H.mem_apply_iff hIK hzK (good_hered hI hz)).mpr hz
      refine ((hub z hz hzK).union (hvb z hz' (hf ▸ H.image hzK))).subset fun a ha ↦ ?_
      by_cases hau : a ∈ u
      exacts [.inr ⟨ha.1, fun h ↦ ha.2 (ZFSet.mem_inter.mpr ⟨hau, h⟩)⟩, .inl ⟨ha.1, hau⟩]
  let L := ZFSet.sep (fun b ↦ ∃ I ∈ K₁ ∩ goods V, ∃ a ∈ aleph1In V, b = ZFSet.pair I a ∧
    ∃ k ∈ ctbl V (aleph1In V), ZFSet.pair I k ∈ g ∧ a ∈ k) (points V)
  have hL : L ∈ V := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ I ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair I a ∧
        ∃ k ∈ ρ 3, ZFSet.pair I k ∈ ρ 4 ∧ a ∈ k) :=
      .bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and (.bex 5
        ((PureDelta0.pair_mem 2 0 7).and (.mem 1 0)))))
    exact sep_mem_of_definable ((h.toDefinable1 (M := V) [K₁ ∩ goods V, aleph1In V,
      ctbl V (aleph1In V), g] (by simp [hD, hW, hC, hg])).of_iff fun _ _ ↦ Iff.rfl) points_mem
  have hm {I} (hI : I ∈ goods V) (hIK : I ∈ K₁) : I ∈ K₁ ∩ goods V :=
    ZFSet.mem_inter.mpr ⟨hIK, hI⟩
  have hgi := isFunction_of_isFunc hgf
  have hgp {I} (hI : I ∈ K₁ ∩ goods V) : ZFSet.pair I (apply g I) ∈ g :=
    pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hI)
  refine ⟨L, hL, apply g, fun I hI hIK ↦ (hgR I (hm hI hIK)).1, fun I hI hIK ↦
    (hgR I (hm hI hIK)).2.1 _ (map_good H hP hh hI hIK) (H.pair_mem hIK), fun I hI hIK z hz hzK ↦
      (almost_iff hW ((mem_goods.mp hI).1.subset z hz)).mpr ((hgR I (hm hI hIK)).2.2 z hz hzK),
    fun I hI hIK a ↦ ?_⟩
  have hs := (mem_goods.mp hI).1.subset _ (hgR I (hm hI hIK)).1
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, I', -, a', -, he, k, -, hk, ha⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact apply_eq_of_mem hgi hk ▸ ha
  · intro ha
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hI, hs ha⟩, I, hm hI hIK, a, hs ha, rfl, _,
      apply_mem_codomain hgf (hm hI hIK), hgp (hm hI hIK), ha⟩

/-- Over a finite set of coordinates, the bounds without a finite set still contain all members of
the product ideal in the submodel modulo finite sets. -/
theorem IsBound.almost {k : ZFSet.{u} → ZFSet.{u}} (hL : IsBound V K h L k) (hK : Model V θ K)
    (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) (hFK : F ⊆ K)
    (hE : Set.Finite {b | b ∈ E}) (hz : z ∈ prodIdeal V F) (hzK : z ∈ K) :
    Almost z (ZFSet.sep (· ∉ E) L) := by
  have hW := aleph1In_mem (M := V)
  obtain ⟨⟨hzV, hzs, -⟩, hfit⟩ := (mem_prodIdeal (mem_of_finite hF hf)).mp hz
  let s (I : ZFSet.{u}) := ZFSet.sep (fun a ↦ ZFSet.pair I a ∈ z) (aleph1In V)
  refine (hE.union (hf.biUnion (t := fun I ↦ ZFSet.pair I '' {a | a ∈ s I ∧ a ∉ k I})
    fun I hIF ↦ (hL.bound I (hF hIF) (hFK hIF) (s I) ?_ ?_).image _)).subset ?_
  · have hd := (mem_goods.mp (hF hIF)).1
    obtain ⟨t, ht, h⟩ := hfit I hIF
    exact hd.down t ht _ (hK.trans (hK.section_mem (hK.aleph1 hzK) hzK (hFK hIF))) fun a ha ↦
      h a (ZFSet.mem_sep.mp ha).1 (ZFSet.mem_sep.mp ha).2
  · exact hK.section_mem (hK.aleph1 hzK) hzK (hFK hIF)
  · rintro b ⟨hb, hbL⟩
    by_cases hbE : b ∈ E
    · exact .inl hbE
    obtain ⟨I, hIF, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hzs hb)
    refine .inr (Set.mem_biUnion (show I ∈ {I | I ∈ F} from hIF) ⟨a, ⟨ZFSet.mem_sep.mpr
      ⟨ha, hb⟩, fun h ↦ hbL (ZFSet.mem_sep.mpr ⟨?_, hbE⟩)⟩, rfl⟩)
    exact (hL.iff I (hF hIF) (hFK hIF) a).mpr h

/-! ### Keeping the room of a promise and of its image -/

/-- The image under `j` of the promise `(F, Y)` has room, also after adding the images of all points
over `F` in `x` and in `L` without `E`. The first three sets are parameters. -/
@[expose] def Safe (W C P L j F Y x E : ZFSet.{u}) : Prop :=
  ∃ F₁ F', ZFSet.pair F₁ F' ∈ j ∧ F₁ = F ∧ ∃ Y₁ Y', ZFSet.pair Y₁ Y' ∈ j ∧ Y₁ = Y ∧
    ∃ w ∈ C, (∀ I ∈ F, ∀ a ∈ W, (ZFSet.pair I a ∈ x ∨ ZFSet.pair I a ∈ L ∧ ZFSet.pair I a ∉ E) →
      ∃ I₁ I', ZFSet.pair I₁ I' ∈ j ∧ I₁ = I ∧ ZFSet.pair I' a ∈ w) ∧ HoldsForm W C P F' Y' w

/-- The relation `Safe` is bounded. -/
theorem pureDelta0_safe (w c s l j f y x e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Safe (ρ w) (ρ c) (ρ s) (ρ l) (ρ j) (ρ f) (ρ y) (ρ x) (ρ e)) :=
  (PureDelta0.bex_pair_mem j ((PureDelta0.eq 1 (f + 2)).and (.bex_pair_mem (j + 2)
    ((PureDelta0.eq 1 (y + 4)).and (.bex (c + 4) ((PureDelta0.ball (f + 5) (.ball (w + 6)
      (((PureDelta0.pair_mem 1 0 (x + 7)).or ((PureDelta0.pair_mem 1 0 (l + 7)).and
        (PureDelta0.pair_mem 1 0 (e + 7)).not)).imp (.bex_pair_mem (j + 7)
          ((PureDelta0.eq 1 3).and (.pair_mem 0 2 4)))))).and
            (pureDelta0_holdsForm (w + 5) (c + 5) (s + 5) 3 1 0))))))).of_iff fun _ ↦ Iff.rfl

section
variable (H : IsoPair V θ K₁ K₂ h) (hP : idealConds V ∈ K₁)
  (hh : apply h (idealConds V) = idealConds V)
include H hP hh

/-- The image of a finite set of good ideals is a finite set of good ideals. -/
theorem map_finite (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) (hFK : F ∈ K₁) :
    F ⊆ K₁ ∧ (∀ J, J ∈ apply h F ↔ ∃ I ∈ F, apply h I = J) ∧ apply h F ⊆ goods V ∧
      Set.Finite {I | I ∈ apply h F} := by
  have hc := CccPrecaliber.isCountableIn_of_finite (mem_of_finite hF hf) hf
  have hs := H.model₁.countable_subset hFK hc
  have hm (J) : J ∈ apply h F ↔ ∃ I ∈ F, apply h I = J := H.mem_image hFK hc
  refine ⟨hs, hm, fun J hJ ↦ ?_, (hf.image (apply h)).subset fun J hJ ↦ (hm J).mp hJ⟩
  obtain ⟨I, hI, rfl⟩ := (hm J).mp hJ
  exact map_good H hP hh (hF hI) (hs hI)

/-- What a safe promise gives. -/
theorem Safe.exists_holds (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) (hFK : F ∈ K₁)
    (hs : Safe (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) L h F Y x E) :
    ∃ w, Holds V w (apply h F) (apply h Y) ∧ ∀ I ∈ F, ∀ a ∈ aleph1In V, (ZFSet.pair I a ∈ x ∨
      ZFSet.pair I a ∈ L ∧ ZFSet.pair I a ∉ E) → ZFSet.pair (apply h I) a ∈ w := by
  obtain ⟨F₁, F', hF', rfl, Y₁, Y', hY', rfl, w, -, hw, h'⟩ := hs
  obtain ⟨-, rfl⟩ := H.pair_mem_iff.mp hF'
  obtain ⟨-, rfl⟩ := H.pair_mem_iff.mp hY'
  obtain ⟨-, -, hg, hfin⟩ := map_finite H hP hh hF hf hFK
  refine ⟨w, (holdsForm_iff hg hfin).mp h', fun I hI a ha hm ↦ ?_⟩
  obtain ⟨I₁, I', hI', rfl, hm'⟩ := hw I hI a ha hm
  exact (H.pair_mem_iff.mp hI').2 ▸ hm'

/-- **Keeping promises.** For each promise of a condition of the submodel there is a finite set
outside of which all points of the bounds can be added. -/
theorem exists_safe {k : ZFSet.{u} → ZFSet.{u}}
    (hk : ∀ I ∈ goods V, I ∈ K₁ → k I ∈ apply h I)
    (hL : ∀ I ∈ goods V, I ∈ K₁ → ∀ a, ZFSet.pair I a ∈ L ↔ a ∈ k I)
    (hp : ZFSet.pair x S ∈ idealConds V) (hpK : ZFSet.pair x S ∈ K₁)
    (ht : ZFSet.pair F Y ∈ S) : ∃ e ∈ b3FinSubsetsIn V (points V), ∀ E, e ⊆ E →
      Safe (aleph1In V) (ctbl V (points V)) (b3FinSubsetsIn V (points V)) L h F Y x E := by
  have hW := aleph1In_mem (M := V)
  have hK := H.model₁
  obtain ⟨⟨hx, hxs, hxc⟩, ⟨hS, -, hSc⟩, -⟩ := mem_idealConds.mp hp
  obtain ⟨hxK, hSK⟩ := hK.unpair hpK
  have htK := hK.countable_subset hSK hSc ht
  obtain ⟨hFK, hYK⟩ := hK.unpair htK
  obtain ⟨⟨hF, hf⟩, -⟩ := promise_of_mem hp ht
  obtain ⟨hFs, hFm, hF', hf'⟩ := map_finite H hP hh hF hf hFK
  have hFV' := mem_of_finite hF' hf'
  -- the image of the condition
  have hp' := (map_idealCond H hP hh hp hpK).2
  have ht' : ZFSet.pair (apply h F) (apply h Y) ∈ apply h S := by
    rw [← H.map_pair hFK hYK]
    exact (H.mem_iff htK hSK).mp ht
  obtain ⟨⟨hx', hxs', hxc'⟩, -, hfit', hr⟩ := mem_idealConds.mp hp'
  obtain ⟨-, hYV', -⟩ := promise_of_mem hp' ht'
  -- the image of the bounds
  have hpre : ∀ J ∈ apply h F, ∃ I ∈ F, apply h I = J := fun J hJ ↦ (hFm J).mp hJ
  choose! r hrF hr' using hpre
  have hkr : ∀ J ∈ apply h F, k (r J) ∈ J := fun J hJ ↦ by
    have := hk _ (hF (hrF J hJ)) (hFs (hrF J hJ))
    rwa [hr' J hJ] at this
  have hd (J) (hJ : J ∈ apply h F) := (mem_goods.mp (hF' hJ)).1
  obtain ⟨y, hy, hys, hyc, hym⟩ := exists_glue hFV' hf' (g := fun J ↦ k (r J)) fun J hJ ↦
    ⟨trans (hd J hJ).mem (hkr J hJ), (hd J hJ).subset _ (hkr J hJ),
      (hd J hJ).countable _ (hkr J hJ)⟩
  have hyI : y ∈ prodIdeal V (apply h F) := (mem_prodIdeal hFV').mpr ⟨⟨hy, hys, hyc⟩,
    fun J hJ ↦ ⟨_, hkr J hJ, fun a _ h ↦ ((hym J a).mp h).2⟩⟩
  have hX := prod_mem hFV' hW
  obtain ⟨e', he', -, hroom⟩ := (hr _ _ ht').exists_remove (directed_of_goods hF' hf') hYV'
    (inter_mem hx' hX) hyI
  obtain ⟨he's, he'f⟩ := (mem_finSubsetsIn_iff hX).mp he'
  have he'V := trans (b3FinSubsetsIn_mem hX) he'
  -- the finite set, moved back
  have hfin : Set.Finite (⋃ I ∈ {I | I ∈ F}, ZFSet.pair I ''
      (ZFSet.pair (apply h I) ⁻¹' {b | b ∈ e'})) := hf.biUnion fun I _ ↦
    (he'f.preimage fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).2).image _
  obtain ⟨e, he, hem⟩ := CccPrecaliber.exists_finite_mem (M := V) points_mem hfin.toFinset
    fun b hb ↦ by
      obtain ⟨I, hI, a, ha, rfl⟩ := Set.mem_iUnion₂.mp (hfin.mem_toFinset.mp hb)
      exact ZFSet.pair_mem_prod.mpr ⟨hF hI, (ZFSet.pair_mem_prod.mp (he's ha)).2⟩
  have hsub {z} (hz : z ⊆ ZFSet.prod (apply h F) (aleph1In V)) : z ⊆ points V := fun b hb ↦ by
    obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hz hb)
    exact ZFSet.pair_mem_prod.mpr ⟨hF' hI, ha⟩
  let w := (apply h x ∩ ZFSet.prod (apply h F) (aleph1In V)) ∪ ZFSet.sep (· ∉ e') y
  have hy' : ZFSet.sep (· ∉ e') y ∈ V := sep_mem_of_definable (by zfdef) hy
  have h₁ := inter_mem hx' hX
  have hws : w ⊆ ZFSet.prod (apply h F) (aleph1In V) := fun b hb ↦
    (ZFSet.mem_union.mp hb).elim (fun h ↦ (ZFSet.mem_inter.mp h).2)
      fun h ↦ hys (ZFSet.mem_sep.mp h).1
  have hwC : w ∈ ctbl V (points V) := (mem_ctbl points_mem).mpr ⟨union_mem h₁ hy', hsub hws,
    isCountableIn_union h₁ hy' (isCountableIn_of_subset h₁ hx'
      (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hxc')
      (isCountableIn_of_subset hy' hy ZFSet.sep_subset hyc)⟩
  refine ⟨e, he, fun E hE ↦ ⟨F, _, H.pair_mem hFK, rfl, Y, _, H.pair_mem hYK, rfl, w, hwC,
    fun I hI a ha hm ↦ ⟨I, _, H.pair_mem (hFs hI), rfl, ZFSet.mem_union.mpr ?_⟩,
    (holdsForm_iff hF' hf').mpr (hroom _ fun b hb ↦ ?_)⟩⟩
  · have hIF := (hFm _).mpr ⟨I, hI, rfl⟩
    rcases hm with hm | ⟨hm, hn⟩
    · refine .inl (ZFSet.mem_inter.mpr ⟨?_, ZFSet.pair_mem_prod.mpr ⟨hIF, ha⟩⟩)
      have hbK := hK.countable_subset hxK hxc hm
      obtain ⟨I', -, -, a', -, he, hb⟩ := map_point H (hxs hm) hbK
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hb ▸ (H.mem_iff hbK hxK).mp hm
    · refine .inr (ZFSet.mem_sep.mpr ⟨(hym _ a).mpr ⟨hIF, ?_⟩, fun h ↦ hn (hE ?_)⟩)
      · rw [H.inj (hFs (hrF _ hIF)) (hFs hI) (hr' _ hIF)]
        exact (hL I (hF hI) (hFs hI) a).mp hm
      · exact (hem _).mpr (hfin.mem_toFinset.mpr (Set.mem_biUnion
          (show I ∈ {I | I ∈ F} from hI) ⟨a, h, rfl⟩))
  · rcases ZFSet.mem_union.mp (ZFSet.mem_inter.mp hb).1 with h | h
    exacts [.inl h, .inr (ZFSet.mem_sep.mp h)]

end

end TopologyByExample.Forcing.RandomTrees
