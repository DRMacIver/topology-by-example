/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Obstacles

/-!
# Total properness of the sealing poset with control of names for sets of traces

Let `K` be a countable elementary submodel. Below each condition in `K` we find a condition `q`
which is below a member in `K` of each dense set in `K`, and which moreover decides, for countably
many sets of traces and families of boxes, that each name in `K` for a set of traces accumulating at
the empty set meets a box of the family. The hypothesis is that this holds for all sets of traces
in `K`, and that no sequence of traces in the model converges to the empty set.

* `NameRich.exists_strong`: this theorem;
* `tagged`: the poset with an additional parameter in the conditions, so that each elementary
  submodel which contains the poset contains the parameter;
* `exists_totallyProper`: for a suitable parameter this poset is totally proper.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A B J K M X Y p q x y θ 𝒟 𝒯 : ZFSet.{u}}

/-- **Total properness with control of names.** -/
theorem NameRich.exists_strong (hK : NameRich V T A θ K) (hT : IsTree V T A) (hb : Bounded V T)
    (hJ : J ∈ V) (hJc : IsCountableIn V J)
    (hJs : ∀ 𝒯 B, ZFSet.pair 𝒯 B ∈ J → 𝒯 ∈ K ∧ TraceSet V 𝒯 ∧ ¬ Vanishing V 𝒯 ∧ Selects V 𝒯 K B)
    (hpK : p ∈ K) (hp : IsCond V T A p) : ∃ q, IsCond V T A q ∧ Str q p ∧
      (∀ D ∈ K, (∀ q ∈ D, IsCond V T A q) → (∀ r, IsCond V T A r → ∃ q ∈ D, Str q r) →
        ∃ d ∈ D, d ∈ K ∧ Str q d) ∧
      ∀ 𝒯 B, ZFSet.pair 𝒯 B ∈ J → ∀ 𝒟 ∈ K, IsName V T A 𝒯 𝒟 p → ∃ S R, ZFSet.pair S R ∈ B ∧
        ∃ d ∈ K, ZFSet.pair d (ZFSet.pair S R) ∈ 𝒟 ∧ Str q d := by
  have hm := hK.rich.model
  have hKV : K ∈ V := hm.elem.1
  have hKc : IsCountableIn V K := hm.elem.2.1
  obtain ⟨h, hh⟩ := hK.rich.exists_bound hb
  let Q (i x : ZFSet.{u}) := ∃ 𝒟 ∈ V, ∃ 𝒯 ∈ V, ∃ B ∈ V, i = ZFSet.pair 𝒟 (ZFSet.pair 𝒯 B) ∧
    ∃ S ∈ V, ∃ R ∈ V, ZFSet.pair S R ∈ B ∧ ZFSet.pair (fstOf x) (ZFSet.pair S R) ∈ 𝒟
  have hQ : Definable2 V Q := by tvdef [defTerm_fstOf]
  have hKJ := prod_mem hKV hJ
  obtain ⟨q, hq, hqp, hS⟩ := hK.rich.exists_fusion hT hh hpK hp (empty_mem_fins omega_mem)
    (union_mem hKV hKJ) (isCountableIn_union hKV hKJ hKc (isCountableIn_prod hKV hJ hKc hJc))
    (S := fun j ↦ if j = 0 then fun D x ↦ fstOf x ∈ D else Q) 2 fun j ↦ by
      split_ifs
      exacts [.mem' (defTerm_fstOf (.var 1)) (.var 0), hQ]
  refine ⟨q, hq, hqp, fun D hDK hD hden ↦ ?_, fun 𝒯 B hJ' 𝒟 h𝒟K h𝒟 ↦ ?_⟩
  · obtain ⟨r, E, hr, hqr, -, h1⟩ := hS 0 (by omega) D (ZFSet.mem_union.mpr (.inl hDK))
    obtain ⟨hr, hrK, hE⟩ := pair_mem_pairs.mp hr
    simp only [ite_true, fstOf_pair] at h1
    rcases h1 with h1 | h1
    · exact ⟨r, h1, hrK, hqr⟩
    · obtain ⟨r', hr'K, hr'D, hrr, hf⟩ := hK.rich.exists_step hT hh hDK hD hrK hr hE
        (reach_of_dense hT (hm.trans hDK) hD hr hE fun r hr _ ↦ hden r hr)
      exact (h1 r' E (pair_mem_pairs.mpr ⟨hD _ hr'D, hr'K, hE⟩) (fusLe_pair.mpr
        ⟨hrr, fun _ h ↦ h, hf⟩) hr'D).elim
  · obtain ⟨h𝒯K, h𝒯, hv, hB⟩ := hJs 𝒯 B hJ'
    obtain ⟨h𝒯V, hBV⟩ := parts_mem hJ hJ'
    have h𝒟V := hm.trans h𝒟K
    obtain ⟨r, E, hr, hqr, hrp, h1⟩ := hS 1 (by omega) (ZFSet.pair 𝒟 (ZFSet.pair 𝒯 B))
      (ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨h𝒟K, hJ'⟩)))
    obtain ⟨hr, hrK, hE⟩ := pair_mem_pairs.mp hr
    simp only [one_ne_zero, ite_false] at h1
    rcases h1 with h1 | h1
    · obtain ⟨𝒟', -, 𝒯', -, B', -, he, S, -, R, -, h2, h3⟩ := h1
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      rw [fstOf_pair] at h3
      exact ⟨S, R, h2, r, hrK, h3, hqr⟩
    · obtain ⟨S, R, hSR, hSK, hRK, r', hr'K, hr', hrr, hf⟩ := hK.exists_box hT hb hh h𝒯K h𝒯 hv hB
        h𝒟K (h𝒟.of_str hrp) hrK hr hE
      refine (h1 r' E (pair_mem_pairs.mpr ⟨(h𝒟.cond hr').1, hr'K, hE⟩) (fusLe_pair.mpr
        ⟨hrr, fun _ h ↦ h, hf⟩) ⟨𝒟, h𝒟V, 𝒯, h𝒯V, B, hBV, rfl, S, hm.trans hSK, R, hm.trans hRK,
          hSR, ?_⟩).elim
      rwa [fstOf_pair]

/-! ### The poset with a parameter -/

theorem definable_tagLe : Definable2 V fun x y ↦ Str (sndOf x) (sndOf y) :=
  definable_str.app (defTerm_sndOf (.var 0)) (defTerm_sndOf (.var 1))

/-- The sealing poset, with a parameter `X` in each condition. -/
noncomputable def tagged (hT : T ∈ V) (hA : A ∈ V) (hX : X ∈ V) : ForcingPoset V where
  P := ZFSet.prod {X} (conds V T A)
  le := ZFSet.pairSep (fun x y ↦ Str (sndOf x) (sndOf y)) (ZFSet.prod {X} (conds V T A))
    (ZFSet.prod {X} (conds V T A))
  one := ZFSet.pair X top
  P_mem := prod_mem (singleton_mem hX) (conds_mem hT hA)
  le_mem := pairSep_mem definable_tagLe (prod_mem (singleton_mem hX) (conds_mem hT hA))
    (prod_mem (singleton_mem hX) (conds_mem hT hA))
  one_mem := pair_mem hX (TransitiveModel.trans (conds_mem hT hA) ((mem_conds hA).mpr isCond_top))
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, (mem_conds hA).mpr isCond_top⟩
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ TreePoset.pair_mem_sep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := TreePoset.pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := TreePoset.pair_mem_sep.mp h'
    exact TreePoset.pair_mem_sep.mpr ⟨hp, hr, h₁.trans h₂⟩
  le_one := fun p hp ↦ TreePoset.pair_mem_sep.mpr ⟨hp, ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.mem_singleton.mpr rfl, (mem_conds hA).mpr isCond_top⟩, by simp [top, Str]⟩

theorem mem_tagged (hT : T ∈ V) (hA : A ∈ V) (hX : X ∈ V) :
    x ∈ (tagged hT hA hX).P ↔ ∃ p, x = ZFSet.pair X p ∧ IsCond V T A p := by
  constructor
  · intro h
    obtain ⟨X', hX', p, hp, rfl⟩ := ZFSet.mem_prod.mp h
    exact ⟨p, by rw [ZFSet.mem_singleton.mp hX'], (mem_conds hA).mp hp⟩
  · rintro ⟨p, rfl, hp⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, (mem_conds hA).mpr hp⟩

theorem tagged_le (hT : T ∈ V) (hA : A ∈ V) (hX : X ∈ V) :
    (tagged hT hA hX).Le (ZFSet.pair X p) (ZFSet.pair X q) ↔
      IsCond V T A p ∧ IsCond V T A q ∧ Str p q := by
  refine TreePoset.pair_mem_sep.trans ?_
  rw [ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, mem_conds hA, mem_conds hA, sndOf_pair, sndOf_pair]
  simp

/-- An elementary submodel which contains the poset contains the parameter and the second components
of the conditions in it. -/
theorem parameter_mem (hT : T ∈ V) (hA : A ∈ V) (hX : X ∈ V) (hK : Model V θ K)
    (hP : (tagged hT hA hX).P ∈ K) : X ∈ K := by
  obtain ⟨x, hxK, hx⟩ := hK.pick hP ⟨_, (tagged hT hA hX).one_mem_P⟩
  obtain ⟨p, rfl, -⟩ := (mem_tagged hT hA hX).mp hx
  exact (hK.unpair hxK).1

/-- **The sealing poset is totally proper.** For each parameter `Y` there is a larger parameter such
that the elementary submodels containing the poset have the closure properties, and such that the
poset is totally proper. -/
theorem exists_totallyProper (hT : IsTree V T A) (hb : Bounded V T) (hY : Y ∈ V) :
    ∃ X, ∃ hX : X ∈ V, RowHitting.TotallyProper V (tagged hT.T_mem hT.A_mem hX) ∧
      ∀ θ K, Model V θ K → (tagged hT.T_mem hT.A_mem hX).P ∈ K → Y ∈ K ∧ NameRich V T A θ K := by
  have hA := hT.A_mem
  obtain ⟨M, hM, hMK⟩ := exists_nameRich hT
  have hX := pair_mem hY hM
  have key (θ K) (hK : Model V θ K) (hP : (tagged hT.T_mem hA hX).P ∈ K) :
      Y ∈ K ∧ NameRich V T A θ K := by
    obtain ⟨h1, h2⟩ := hK.unpair (parameter_mem hT.T_mem hA hX hK hP)
    exact ⟨h1, hMK θ K hK h2⟩
  refine ⟨_, hX, fun θ hθ hr h1 _ K hKe hP _ x hx hxK ↦ ?_, key⟩
  have hK : Model V θ K := ⟨hθ, hr, h1, hKe⟩
  have hN := (key θ K hK hP).2
  have hXK := parameter_mem hT.T_mem hA hX hK hP
  obtain ⟨p, rfl, hp⟩ := (mem_tagged hT.T_mem hA hX).mp hx
  obtain ⟨q, hq, hqp, hD⟩ := hN.rich.exists_lower_bound hT hb (hK.unpair hxK).2 hp
  refine ⟨ZFSet.pair (ZFSet.pair Y M) q, (tagged_le _ _ _).mpr ⟨hq, hp, hqp⟩,
    fun D hDK hDs hden ↦ ?_⟩
  have hDc {r : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair Y M) r ∈ D) : IsCond V T A r := by
    obtain ⟨r', he, hr'⟩ := (mem_tagged hT.T_mem hA hX).mp (hDs h)
    exact (ZFSet.pair_inj.mp he).2 ▸ hr'
  have hsK : ZFSet.sep (fun r ↦ ZFSet.pair (ZFSet.pair Y M) r ∈ D) (conds V T A) ∈ K :=
    hK.sep hN.conds_mem (.pair_mem 1 0 2) [ZFSet.pair Y M, D] (by simpa using ⟨hXK, hDK⟩)
      fun _ _ ↦ Iff.rfl
  obtain ⟨d, hd, hdK, hqd⟩ := hD _ hsK (fun r hr ↦ hDc (ZFSet.mem_sep.mp hr).2) fun r hr ↦ by
    obtain ⟨y, hy, hyr⟩ := hden _ ((mem_tagged hT.T_mem hA hX).mpr ⟨r, rfl, hr⟩)
    obtain ⟨s, rfl, hs⟩ := (mem_tagged hT.T_mem hA hX).mp (hDs hy)
    exact ⟨s, ZFSet.mem_sep.mpr ⟨(mem_conds hA).mpr hs, hy⟩, ((tagged_le _ _ _).mp hyr).2.2⟩
  have hd' := (ZFSet.mem_sep.mp hd).2
  exact ⟨_, hd', hK.pair hXK hdK, (tagged_le _ _ _).mpr ⟨hq, hDc hd', hqd⟩⟩

end TopologyByExample.Forcing.SealingTree
