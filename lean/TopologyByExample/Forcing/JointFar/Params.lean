/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointFar.Poset
public import TopologyByExample.Forcing.JointFar.Shift
import TopologyByExample.Forcing.PartitionTight.Closure

/-!
# The parameters of the poset in elementary submodels

If a countable elementary submodel contains the set of conditions, then it contains the set `E` of
relations, the set `Z` of ultrafilters, the list `k` of ultrafilters and the decreasing sequence
`B`. An isomorphism of submodels which fixes the set of conditions fixes `E`, `k` and `B`, and it
maps a condition to a condition with the same ultrafilters and the same ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {E Z k B : ZFSet.{u}}
variable {A C K K₁ K₂ R h m p q x z θ : ZFSet.{u}}

/-! ### Components in the submodel -/

/-- The components of a condition belong to each submodel containing the condition. -/
theorem parts_mem (hK : Model V θ K) (hp : p ∈ jconds V E Z k B) (hpK : p ∈ K) :
    (k ∈ K ∧ B ∈ K ∧ reals V ∈ K) ∧ jpars V k B ∈ K ∧ sup p ∈ K ∧ ht p ∈ K ∧ mar p ∈ K ∧
      prm p ∈ K := by
  rw [eq_jcond hp] at hpK
  obtain ⟨h1, h2⟩ := hK.unpair hpK
  obtain ⟨h3, h4⟩ := hK.unpair h2
  obtain ⟨h5, h6⟩ := hK.unpair h4
  obtain ⟨h7, h8⟩ := hK.unpair h1
  obtain ⟨h9, h10⟩ := hK.unpair h8
  obtain ⟨h11, h12⟩ := hK.unpair h10
  exact ⟨⟨h3, h5, h6⟩, h2, h7, h9, h11, h12⟩

/-- Sets of the submodel with the same members in the submodel are equal. -/
theorem ext_model (hK : Model V θ K) (hA : A ∈ K) (hC : C ∈ K)
    (h : ∀ x ∈ K, x ∈ A ↔ x ∈ C) : A = C := by
  have hsub {A C : ZFSet.{u}} (hA : A ∈ K) (hC : C ∈ K) (h : ∀ x ∈ K, x ∈ A → x ∈ C) :
      A ⊆ C := fun x hx ↦ by
    by_contra hn
    obtain ⟨y, hy, hyA, hyC⟩ := hK.witness hA (P := fun x ↦ x ∉ C)
      (PureDelta0.mem 0 1).not [C] (by simpa using hC) (fun _ _ ↦ Iff.rfl) ⟨x, hx, hn⟩
    exact hyC (h y hy hyA)
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ hsub hA hC (fun x hx ↦ (h x hx).mp) hx,
    fun hx ↦ hsub hC hA (fun x hx ↦ (h x hx).mpr) hx⟩

/-- The union of the union. -/
@[expose] def un (x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (ZFSet.sUnion x)

theorem un_mem (hK : Model V θ K) (hx : x ∈ K) : un x ∈ K := hK.sUnion_mem (hK.sUnion_mem hx)

theorem mem_un {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ x) : a ∈ un x ∧ b ∈ un x := by
  have h1 : ({a, b} : ZFSet.{u}) ∈ ZFSet.sUnion x := ZFSet.mem_sUnion.mpr
    ⟨_, h, by simp [ZFSet.pair]⟩
  exact ⟨ZFSet.mem_sUnion.mpr ⟨_, h1, ZFSet.mem_pair.mpr (.inl rfl)⟩,
    ZFSet.mem_sUnion.mpr ⟨_, h1, ZFSet.mem_pair.mpr (.inr rfl)⟩⟩

namespace JointSetting

variable (S : JointSetting V E Z k B)

include S

/-- There is a condition with a given mark. -/
theorem jcond_mark (hR : R ∈ E) (hz : z ∈ Z) :
    jcond V k B ∅ ∅ {ZFSet.pair R (ZFSet.pair ∅ z)} ∅ ∈ jconds V E Z k B := by
  have h0 {X : ZFSet.{u}} (hX : X ∈ V) : ∅ ∈ ctbl V X :=
    (mem_ctbl hX).mpr ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩
  have hm : ZFSet.pair R (ZFSet.pair ∅ z) ∈ marks V E Z := ZFSet.pair_mem_prod.mpr
    ⟨hR, ZFSet.pair_mem_prod.mpr ⟨h0 aleph1In_mem, hz⟩⟩
  have hmV := trans S.marks_mem hm
  refine jcond_mem.mpr ⟨h0 aleph1In_mem, omega_subset_aleph1In ZFSet.omega_zero,
    (mem_ctbl S.marks_mem).mpr ⟨singleton_mem hmV, fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hm,
      isCountableIn_singleton hmV⟩,
      h0 S.jproms_mem, fun x hx ↦ ?_⟩
  obtain rfl := ZFSet.mem_singleton.mp hx
  refine ⟨∅, mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩, _, omega_reals, ?_,
    fun ξ hξ ↦ (ZFSet.notMem_empty _ hξ).elim, .of_subset (sub_omega (S.seq_reals
      (omega_subset_aleph1In ZFSet.omega_zero)))⟩
  rw [fst_pair]
  exact (S.setting R hR).far_empty

/-- The parameters belong to each submodel containing the set of conditions. -/
theorem params_mem (hK : Model V θ K) (hP : jconds V E Z k B ∈ K) :
    ParModel V θ K E k B ∧ Z ∈ K := by
  have hne : ∃ x, x ∈ K := ⟨_, hP⟩
  obtain ⟨p, hpK, hp⟩ := hK.pick hP ⟨_, S.one_mem⟩
  obtain ⟨⟨hk, hB, hr⟩, -⟩ := parts_mem hK hp hpK
  have h2 := un_mem hK hP
  have h4 := un_mem hK h2
  have h6 := un_mem hK h4
  have h8 := un_mem hK h6
  have h9 := hK.sUnion_mem h8
  have h11 := un_mem hK h9
  have h13 := un_mem hK h11
  obtain ⟨z₀, hz₀⟩ := S.ults_nonempty
  obtain ⟨R₀, hR₀⟩ := S.rels_nonempty
  -- the marks of all conditions
  let Q (m : ZFSet.{u}) : Prop := ∃ p ∈ jconds V E Z k B, ∃ a ∈ un (jconds V E Z k B),
    ∃ c ∈ un (jconds V E Z k B), p = ZFSet.pair a c ∧ ∃ s ∈ un (un (jconds V E Z k B)),
      ∃ b ∈ un (un (jconds V E Z k B)), a = ZFSet.pair s b ∧
        ∃ β ∈ un (un (un (jconds V E Z k B))), ∃ d ∈ un (un (un (jconds V E Z k B))),
          b = ZFSet.pair β d ∧ ∃ M ∈ un (un (un (un (jconds V E Z k B)))),
            ∃ Φ ∈ un (un (un (un (jconds V E Z k B)))), d = ZFSet.pair M Φ ∧ m ∈ M
  have hQs {m} (hm : Q m) : m ∈ marks V E Z := by
    obtain ⟨p, hp, a, -, c, -, rfl, s, -, b, -, rfl, β, -, d, -, rfl, M, -, Φ, -, rfl, hm⟩ := hm
    have := (S.mem_mar hp).2.1
    simp only [mar, pro, fst_pair, snd_pair] at this
    exact this hm
  have hQm {R z} (hR : R ∈ E) (hz : z ∈ Z) : Q (ZFSet.pair R (ZFSet.pair ∅ z)) ∧
      ZFSet.pair R (ZFSet.pair ∅ z) ∈ ZFSet.sUnion (un (un (un (un (jconds V E Z k B))))) := by
    have hp := S.jcond_mark hR hz
    obtain ⟨h1, h2⟩ := mem_un hp
    obtain ⟨h3, h4⟩ := mem_un h1
    obtain ⟨h5, h6⟩ := mem_un h4
    obtain ⟨h7, h8⟩ := mem_un h6
    exact ⟨⟨_, hp, _, h1, _, h2, rfl, _, h3, _, h4, rfl, _, h5, _, h6, rfl, _, h7, _, h8, rfl,
      ZFSet.mem_singleton.mpr rfl⟩, ZFSet.mem_sUnion.mpr ⟨_, h7, ZFSet.mem_singleton.mpr rfl⟩⟩
  have hX := sep_mem_model hK h9 (R := Q) (by unfold Q; bdef hne)
  set X := ZFSet.sep Q (ZFSet.sUnion (un (un (un (un (jconds V E Z k B))))))
  have hE := sep_mem_model hK h11 (R := fun R ↦ ∃ x ∈ un (ZFSet.sUnion (un (un (un (un
    (jconds V E Z k B)))))), ZFSet.pair R x ∈ X) (by bdef hne)
  have hZ := sep_mem_model hK h13 (R := fun z ↦ ∃ R ∈ un (ZFSet.sUnion (un (un (un (un
    (jconds V E Z k B)))))), ∃ x ∈ un (ZFSet.sUnion (un (un (un (un (jconds V E Z k B)))))),
      ∃ t ∈ un (un (ZFSet.sUnion (un (un (un (un (jconds V E Z k B))))))),
        x = ZFSet.pair t z ∧ ZFSet.pair R x ∈ X) (by bdef hne)
  refine ⟨⟨hK, ?_, hk, hB, hr⟩, ?_⟩
  · convert hE
    ext R
    rw [ZFSet.mem_sep]
    constructor
    · intro hR
      obtain ⟨h1, h2⟩ := hQm hR hz₀
      exact ⟨(mem_un h2).1, _, (mem_un h2).2, ZFSet.mem_sep.mpr ⟨h2, h1⟩⟩
    · rintro ⟨-, x, -, h⟩
      exact (ZFSet.pair_mem_prod.mp (hQs (ZFSet.mem_sep.mp h).2)).1
  · convert hZ
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨h1, h2⟩ := hQm hR₀ hz
      have h3 := mem_un h2
      exact ⟨(mem_un h3.2).2, _, h3.1, _, h3.2, _, (mem_un h3.2).1, rfl,
        ZFSet.mem_sep.mpr ⟨h2, h1⟩⟩
    · rintro ⟨-, R, -, x, -, t, -, rfl, h⟩
      exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hQs (ZFSet.mem_sep.mp h).2)).2).2

/-! ### Isomorphisms of submodels -/

omit S in
/-- An isomorphism which fixes the set of conditions maps conditions to conditions with the same
ultrafilters and the same ordinal. -/
theorem map_cond (H : IsoPair V θ K₁ K₂ h) (hP : jconds V E Z k B ∈ K₁)
    (hh : apply h (jconds V E Z k B) = jconds V E Z k B) (hp : p ∈ jconds V E Z k B)
    (hpK : p ∈ K₁) : apply h p ∈ jconds V E Z k B ∧ sup (apply h p) = sup p ∧
      ht (apply h p) = ht p ∧ mar (apply h p) = apply h (mar p) ∧
        prm (apply h p) = apply h (prm p) ∧ apply h (jpars V k B) = jpars V k B := by
  have h1 := hh ▸ (H.mem_iff hpK hP).mp hp
  obtain ⟨-, hpa, hs, hb, hm, hf⟩ := parts_mem H.model₁ hp hpK
  obtain ⟨hc1, hc2, -⟩ := mem_jconds hp
  have hfix {x} (hx : x ∈ aleph1In V) (hxK : x ∈ K₁) : apply h x = x :=
    H.fix hxK (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hx)
  have he : apply h p = ZFSet.pair (ZFSet.pair (apply h (sup p)) (ZFSet.pair (apply h (ht p))
      (ZFSet.pair (apply h (mar p)) (apply h (prm p))))) (apply h (jpars V k B)) := by
    have hK := H.model₁
    conv_lhs => rw [eq_jcond hp, jcond]
    rw [H.map_pair (hK.pair hs (hK.pair hb (hK.pair hm hf))) hpa, H.map_pair hs (hK.pair hb
      (hK.pair hm hf)), H.map_pair hb (hK.pair hm hf), H.map_pair hm hf]
  obtain ⟨-, hs1, hsc⟩ := (mem_ctbl aleph1In_mem).mp hc1
  have hsK := H.model₁.countable_subset hs hsc
  refine ⟨h1, ?_, ?_, ?_, ?_, ?_⟩
  · rw [he, sup, fst_pair, fst_pair]
    ext x
    rw [H.mem_image hs hsc]
    constructor
    · rintro ⟨y, hy, rfl⟩
      rwa [hfix (hs1 hy) (hsK hy)]
    · exact fun hx ↦ ⟨x, hx, hfix (hs1 hx) (hsK hx)⟩
  · rw [he, ht, fst_pair, snd_pair, fst_pair, hfix hc2 hb]
  · rw [he, mar, pro, fst_pair, snd_pair, snd_pair, fst_pair]
  · rw [he, prm, pro, fst_pair, snd_pair, snd_pair, snd_pair]
  · rw [eq_jcond h1] at he
    exact (ZFSet.pair_inj.mp he).2.symm

private theorem map_rel (H : IsoPair V θ K₁ K₂ h) (hP : jconds V E Z k B ∈ K₁)
    (hh : apply h (jconds V E Z k B) = jconds V E Z k B) (hR : R ∈ E) (hRK : R ∈ K₁) :
    apply h R ∈ E := by
  have hK := H.model₁
  obtain ⟨hKp, hZ⟩ := S.params_mem hK hP
  obtain ⟨z, hzK, hz⟩ := hK.pick hZ S.ults_nonempty
  have h0 := hK.countable_subset (hK.omega_mem hP) isCountableIn_omega ZFSet.omega_zero
  have hm := hK.pair hRK (hK.pair h0 hzK)
  have hs : ({ZFSet.pair R (ZFSet.pair ∅ z)} : ZFSet.{u}) ∈ K₁ := hK.finite_mem hm
    ((Set.finite_singleton _).subset fun _ h ↦ ZFSet.mem_singleton.mp h)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hm
  have hp := S.jcond_mark hR hz
  have hpK : jcond V k B ∅ ∅ {ZFSet.pair R (ZFSet.pair ∅ z)} ∅ ∈ K₁ :=
    hK.pair (hK.pair h0 (hK.pair h0 (hK.pair hs h0))) (hK.pair hKp.list (hK.pair hKp.seq hKp.real))
  obtain ⟨h1, -, -, h2, -⟩ := map_cond H hP hh hp hpK
  rw [mar_jcond] at h2
  have h3 := (H.mem_iff hm hs).mp (ZFSet.mem_singleton.mpr rfl)
  rw [← h2, H.map_pair hRK (hK.pair h0 hzK)] at h3
  exact (ZFSet.pair_mem_prod.mp ((S.mem_mar h1).2.1 h3)).1

/-- An isomorphism which fixes the set of conditions maps relations of the family to relations of
the family and preserves descriptions of the sets around an ultrafilter. -/
theorem side_map (H : IsoPair V θ K₁ K₂ h) (hP : jconds V E Z k B ∈ K₁)
    (hh : apply h (jconds V E Z k B) = jconds V E Z k B) : Side V E k B K₁ (apply h) := by
  have hK := H.model₁
  obtain ⟨hKp, -⟩ := S.params_mem hK hP
  have hP₂ : jconds V E Z k B ∈ K₂ := hh ▸ H.image hP
  obtain ⟨hKp₂, -⟩ := S.params_mem H.model₂ hP₂
  obtain ⟨p, hpK, hp⟩ := hK.pick hP ⟨_, S.one_mem⟩
  obtain ⟨-, -, -, -, -, hpa⟩ := map_cond H hP hh hp hpK
  rw [jpars, H.map_pair hKp.list (hK.pair hKp.seq hKp.real), H.map_pair hKp.seq hKp.real] at hpa
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hpa
  obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
  obtain ⟨i, hi, hih⟩ := H.symm
  refine S.side_iso H hKp (ext_model H.model₂ (H.image hKp.rels) hKp₂.rels fun x hx ↦ ?_) h1 h2 h3
  obtain ⟨y, hy, rfl⟩ := H.preimage hx
  rw [← H.mem_iff hy hKp.rels]
  refine ⟨fun h ↦ S.map_rel H hP hh h hy, fun h ↦ ?_⟩
  exact hih y hy ▸ S.map_rel hi hP₂ (by simpa only [hh] using hih _ hP) h hx

/-- An isomorphism which fixes the order preserves it. -/
theorem map_le (H : IsoPair V θ K₁ K₂ h) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ jconds V E Z k B) (hpK : p ∈ K₁)
    (hq : q ∈ jconds V E Z k B) (hqK : q ∈ K₁) (hqp : JLe k B q p) :
    JLe k B (apply h q) (apply h p) := by
  have h1 := (H.mem_iff (H.model₁.pair hqK hpK) hL).mp (S.le_iff.mpr ⟨hq, hp, hqp⟩)
  rw [hhL, H.map_pair hqK hpK] at h1
  exact (S.le_iff.mp h1).2.2

end JointSetting

end TopologyByExample.Forcing.FarRelationRows.Joint
