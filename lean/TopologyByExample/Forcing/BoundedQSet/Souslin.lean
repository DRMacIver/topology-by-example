/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Decide
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The coding forcing preserves Souslin trees

A named dense upward closed subset of a Souslin tree contains, as forced by some condition, all
nodes above some countable level. The condition is obtained by fusion, deciding one after the
other the nodes of the tree at the height of a countable elementary submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BoundedQSet

open TransitiveModel PartitionForcing PPointLimit

variable {B A e Y p r F E T : ZFSet.{u}}

/-- Below `t`, all conditions defined on `F` put the node `y` into the set named by `E`. -/
def Puts (C e E r F y m w t : ZFSet.{u}) : Prop :=
  t ⊆ r ∧ (∀ k ∈ F, Free e t k) ∧
    (∀ s ∈ C, s ⊆ t → (∀ k ∈ F, ¬Free e s k) → ZFSet.pair s y ∈ E) ∧
    ∀ k ∈ m, k ∉ F → Free e r k → Follows e t w k

namespace Setting

variable {M : CTM.{u}} (S : Setting M.carrier B A e Y)

include S

/-- Beyond some countable level all nodes can be put into the set, for given values below `m`. -/
private theorem exists_level_one {Q : ForcingPoset M.carrier}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd M.carrier B A e Y ∧ t ∈ Cnd M.carrier B A e Y ∧ s ⊆ t)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E)
    (hp : p ∈ Cnd M.carrier B A e Y)
    (hr : r ∈ Cnd M.carrier B A e Y) (hrp : r ⊆ p) (hF : F ∈ M.carrier) {m₀ : ℕ}
    (hFm : F ⊆ zfNat m₀) (hf : ∀ k ∈ F, Free e r k) (m : ℕ) {w : ZFSet.{u}} (hw : w ∈ M.carrier) :
    ∃ γ ∈ aleph1In M.carrier, ∀ y ∈ T, γ ⊆ dom y →
      ∃ t ∈ Cnd M.carrier B A e Y, Puts (Cnd M.carrier B A e Y) e E r F y (zfNat m) w t := by
  have hC := S.memC
  have hω := omega_mem (M := M.carrier)
  have hmV : zfNat.{u} m ∈ M.carrier := trans hω (zfNat_mem_omega m)
  have hn1 : zfNat.{u} 1 ∈ M.carrier := trans hω (zfNat_mem_omega 1)
  have hEm := hE.mem
  have hrV := trans hC hr
  have hh := definable_has S.meme
  have hfr := definable_free S.meme
  refine hTS.exists_level hT (by unfold Puts Follows; zfdef [hh, hfr])
    (fun y _ z hz hyz ⟨t, ht, h₁, h₂, h₃, h₄⟩ ↦ ⟨t, ht, h₁, h₂,
      fun s hs hst hsF ↦ hE.up _ _ _ hz (h₃ s hs hst hsF) hyz, h₄⟩) fun x hx ↦ ?_
  let σ := {y : ZFSet.{u} // y ∈ T ∧ x ⊆ y}
  let _ : Preorder σ :=
    { le := fun a b ↦ a.val ⊆ b.val
      le_refl := fun _ _ h ↦ h
      le_trans := fun _ _ _ h k _ hz ↦ k (h hz) }
  obtain ⟨q, hq, hqr, hqF, hqw⟩ := S.exists_fill hr hF hw m
  have hFω {k} (hk : k ∈ F) : k ∈ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega m₀) (hFm hk)
  obtain ⟨y, -, t, ht, htq, htF, hdec⟩ := S.exists_decided (σ := σ) (p := r)
    (Γ := fun y s ↦ ZFSet.pair s y.val ∈ E) (fun y s hs hsr ↦ by
      obtain ⟨t, ht, z, hz, hyz, h⟩ := hE.dense s ((hle _ _).mpr ⟨hs, hp, fun _ h ↦ hrp (hsr h)⟩)
        y.val y.property.1
      obtain ⟨ht, -, hts⟩ := (hle _ _).mp ht
      exact ⟨⟨z, hz, fun _ h ↦ hyz (y.property.2 h)⟩, hyz, t, ht, hts, h⟩)
    (fun y z s t h hyz ht hts ↦ hE.up _ _ _ z.property.1
      (hE.down _ _ _ h ((hle _ _).mpr ⟨ht, ((hle _ _).mp (Q.le_refl _ (hE.sub _ _ h).1)).1, hts⟩))
        hyz) hq hqr hF hFm
    (fun k hk ↦ hqF k (.inl hk) (hf k hk) (hFω hk)) ⟨x, hx, fun _ h ↦ h⟩
  exact ⟨y.val, y.property.1, y.property.2, t, ht, fun _ h ↦ hqr (htq h), htF, hdec,
    fun k hk hkF hkr ↦ ⟨fun h ↦ ((hqw k hk hkF hkr).1 h).mono htq,
      fun h ↦ ((hqw k hk hkF hkr).2 h).mono htq⟩⟩

/-- Beyond some countable level all nodes can be put into the set. -/
private theorem exists_level_all {Q : ForcingPoset M.carrier}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd M.carrier B A e Y ∧ t ∈ Cnd M.carrier B A e Y ∧ s ⊆ t)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E)
    (hp : p ∈ Cnd M.carrier B A e Y)
    (hr : r ∈ Cnd M.carrier B A e Y) (hrp : r ⊆ p) (hF : F ∈ M.carrier) {m₀ : ℕ}
    (hFm : F ⊆ zfNat m₀) (hf : ∀ k ∈ F, Free e r k) :
    ∃ γ ∈ aleph1In M.carrier, ∀ y ∈ T, γ ⊆ dom y → ∀ m ∈ ZFSet.omega.{u},
      ∀ w ∈ powersetIn M.carrier ZFSet.omega.{u}, w ⊆ m →
        ∃ t ∈ Cnd M.carrier B A e Y, Puts (Cnd M.carrier B A e Y) e E r F y m w t := by
  have hC := S.memC
  have hω := omega_mem (M := M.carrier)
  have hPω := powersetIn_mem hω
  have hn1 : zfNat.{u} 1 ∈ M.carrier := trans hω (zfNat_mem_omega 1)
  have hEm := hE.mem
  have hrV := trans hC hr
  have hh := definable_has S.meme
  have hfr := definable_free S.meme
  have ho := isOrdinal_aleph1In (M := M.carrier)
  let R m w γ := ∀ y ∈ T, γ ⊆ dom y →
    ∃ t ∈ Cnd M.carrier B A e Y, Puts (Cnd M.carrier B A e Y) e E r F y m w t
  have hR : Definable3 M.carrier R := by unfold R Puts Follows; zfdef [hh, hfr]
  have hmono {m w α β} (hαβ : α ∈ β) (hβ : β ∈ aleph1In M.carrier) (h : R m w α) : R m w β :=
    fun y hy hd ↦ h y hy fun _ hx ↦ hd ((ho.mem hβ).isTransitive _ hαβ hx)
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound (N := M.carrier) hω isCountableIn_omega
    (R := fun m γ ↦ ∀ w ∈ powersetIn M.carrier ZFSet.omega.{u}, w ⊆ m → R m w γ)
    (by zfdef [hR]) fun m hm ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      have hmV : zfNat.{u} m ∈ M.carrier := trans hω hm
      have hPm := powersetIn_mem hmV
      obtain ⟨α, hα, hb⟩ := exists_countable_bound (N := M.carrier) hPm
        (countable_of_size hPm (size_subsets m)) (R := R (zfNat m)) (by zfdef [hR]) fun w hw ↦
          S.exists_level_one hle hT hTS hE hp hr hrp hF hFm hf m ((mem_powersetIn hmV).mp hw).1
      refine ⟨α, hα, fun w hw hwm ↦ ?_⟩
      obtain ⟨i, hi, h⟩ := hb w (mem_subsets ((mem_powersetIn hω).mp hw).1 hwm)
      exact hmono hi hα h
  refine ⟨γ, hγ, fun y hy hd m hm w hw hwm ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := hb m hm
  exact hmono hi hγ (h w hw hwm) y hy hd

/-- A named dense upward closed set can be decided on a whole level. -/
private theorem exists_bounded {Q : ForcingPoset M.carrier}
    (hle : ∀ s t, Q.Le s t ↔ s ∈ Cnd M.carrier B A e Y ∧ t ∈ Cnd M.carrier B A e Y ∧ s ⊆ t)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks Q p T E)
    (hp : p ∈ Cnd M.carrier B A e Y) :
    ∃ q, Q.Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded Q T E q γ := by
  have hC := S.memC
  have hω := omega_mem (M := M.carrier)
  have hPω := powersetIn_mem hω
  have hn1 : zfNat.{u} 1 ∈ M.carrier := trans hω (zfNat_mem_omega 1)
  have hEm := hE.mem
  have hpV := trans hC hp
  have h1M := aleph1In_mem (M := M.carrier)
  have hh := definable_has S.meme
  have hfr := definable_free S.meme
  obtain ⟨c₀, hc₀, hstep⟩ := exists_stepCode hC S.memA S.memB S.meme
  obtain ⟨c₁, hc₁, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨c₂, hc₂, hlev⟩ := code_sections (V := M.carrier) (domains := [Cnd M.carrier B A e Y,
      powersetIn M.carrier ZFSet.omega]) h1M (by simp [hC, hPω])
    (R := fun ν ↦ ∀ y ∈ T, ν 0 ⊆ dom y → ∀ m ∈ ZFSet.omega.{u},
      ∀ w ∈ powersetIn M.carrier ZFSet.omega.{u}, w ⊆ m →
        ∃ t ∈ Cnd M.carrier B A e Y, Puts (Cnd M.carrier B A e Y) e E (ν 1) (ν 2) y m w t)
    (by unfold Puts Follows; zfdef [hh, hfr])
  obtain ⟨c₃, hc₃, hsec⟩ := code_sections (V := M.carrier) (domains := [T]) hC (by simp [hT])
    (R := fun ν ↦ ZFSet.pair (ν 0) (ν 1) ∈ E) (by zfdef)
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [p, c₀, c₁, c₂, c₃]) (by
    simp [hpV, hc₀, hc₁, hc₂, hc₃])
  have hpN := hN p (by simp)
  obtain ⟨δ, f, hL⟩ := hnodes θ N hm (hN c₁ (by simp))
  replace hlev := hlev θ N hm (hN c₂ (by simp))
  replace hsec := hsec θ N hm (hN c₃ (by simp))
  have hfm := hL.mem
  let R := ZFSet.pairSep (fun i s ↦ ∃ x ∈ T, ZFSet.pair i x ∈ f ∧ ZFSet.pair s x ∈ E) ZFSet.omega
    (Cnd M.carrier B A e Y)
  have hR : R ∈ M.carrier := pairSep_mem (by zfdef) hω hC
  have hRi {i s} : ZFSet.pair i s ∈ R ↔ i ∈ ZFSet.omega ∧ s ∈ Cnd M.carrier B A e Y ∧
      ∃ x ∈ T, ZFSet.pair i x ∈ f ∧ ZFSet.pair s x ∈ E := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply f (zfNat i)) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hL.func)
      ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  obtain ⟨q, hq, hqp, hfus⟩ := S.fusion hm (hstep θ N hm (hN c₀ (by simp))) hR hp hpN
    fun i r hrN hr hrp F hF m hFm hf ↦ by
      have hFN : F ∈ N := by
        refine hm.finite_mem hrN (Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top ?_
          (size_mono hFm))) fun z hz ↦ elemSubmodel_omega_subset hm.mem hm.regular hm.omega
            hm.elem.2.2 ⟨r, hrN⟩ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hFm hz))
        rw [size_zfNat]; exact ENat.natCast_ne_top m
      have hFP : F ∈ powersetIn M.carrier ZFSet.omega := (mem_powersetIn hω).mpr ⟨hF, fun k hk ↦
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) (hFm hk)⟩
      obtain ⟨γ, hγN, hγ⟩ := hm.pick (hlev [r, F] (.cons ⟨hrN, hr⟩ (.cons ⟨hFN, hFP⟩ .nil))) (by
        obtain ⟨γ, hγ, h⟩ := S.exists_level_all hle hT hTS hE hp hr hrp hF hFm hf
        exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨y, hyN, hyT, hye, hγy⟩ := hL.low γ hγN hγ1 i
      have heT := apply_mem_codomain hL.func (zfNat_mem_omega i)
      refine ⟨_, hsec [y] (.cons ⟨hyN, hyT⟩ .nil), ZFSet.sep_subset, fun s hs ↦ ?_,
        fun m w hw hwm ↦ ?_⟩
      · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
        exact hRi.mpr ⟨zfNat_mem_omega i, hs, _, heT, hent i, hE.up _ _ _ heT h hye⟩
      · obtain ⟨t, ht, h₁, h₂, h₃, h₄⟩ := hγ y hyT hγy _ (zfNat_mem_omega m) w hw hwm
        exact ⟨t, ht, h₁, h₂, fun s hs hst hsF ↦ ZFSet.mem_sep.mpr ⟨hs, h₃ s hs hst hsF⟩, h₄⟩
  refine ⟨q, (hle _ _).mpr ⟨hq, hp, hqp⟩, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨F, -, m, hFm, -, r, -, -, hqr, -, hdec⟩ := hfus i
  obtain ⟨hs, -, hsq⟩ := (hle _ _).mp hs
  obtain ⟨t, ht, hts, htF⟩ := S.exists_total hs m
  obtain ⟨-, -, x, -, hx, h⟩ := hRi.mp (hdec t ht (fun _ h ↦ hqr (hsq (hts h)))
    fun k hk ↦ htF k (hFm hk))
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hL.func) hx
  exact ⟨t, (hle _ _).mpr ⟨ht, hs, hts⟩, h⟩

end Setting

/-- **The coding forcing preserves Souslin trees.** -/
theorem codePoset_souslin (M : CTM.{u}) {hB : B ∈ M.carrier} {hA : A ∈ M.carrier}
    {he : e ∈ M.carrier} {hY : Y ∈ M.carrier} (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (codePoset M.carrier aleph1In_mem hB hA he hY) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  by_cases h : IsCode e ∧ IsTower M.carrier (aleph1In M.carrier) B A
  · have S : Setting M.carrier B A e Y := ⟨hB, hA, he, hY, h.1, h.2⟩
    exact souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ codePoset_isProper hG)
      fun _ _ hE hp ↦ S.exists_bounded (fun _ _ ↦ codePoset_le) hT hTS hE hp
  · exact (codePoset_single h).souslin M hT hTS hG

end TopologyByExample.Forcing.BoundedQSet
