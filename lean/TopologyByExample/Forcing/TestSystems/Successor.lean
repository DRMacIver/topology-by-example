/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.TestSystems.LastValue
public import TopologyByExample.Forcing.TestSystems.Limit
import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# The successor step for test systems

If the iterand at a stage has the one-step property for a set of rates, then the extension property
of good conditions passes to the next stage. With the limit step it holds at all stages.

We prove this for a set of bad tests given at a stage `β₀`, and derive the case of a set in the
model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

open LaverHitting (predecessor)
open LaverHitting.Successor (stage steps)

variable {M : CTM.{u}} {κ γ β₀ Bd p u E D Z R O J z θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}}
  {T : TestSystem.{u}} {bad : ZFSet.{u} → ZFSet.{u} → Prop} {h₀ : β₀ ∈ insert κ κ}

namespace Relative

/-- Below `s` the conditions respect `p` and the demands. -/
private def Resp (S : CSIterSpec M κ) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (bad : ZFSet.{u} → ZFSet.{u} → Prop) (p p' E D Z s : ZFSet.{u}) : Prop :=
  ∀ v ∈ (P S hs).P, (P S hs).Le v s → ∀ v' ∈ (stage S hγ).P, v' = restrict v γ →
    (stage S hγ).Le v' p' → (P S hs).Le v p ∧
      (FreeV S (ZFSet.mem_insert_of_mem κ hγ) bad E Z v' → FreeV S hs bad D Z v)

/-- Members of the first generic set belong to the joint one. -/
private theorem mem_join (hu : u ∈ K) (hK : IsGeneric (stage S hγ) K) : u ∈ join S hs K H := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hP := hK.subset hu
  have h1 := lift_le hs (fun _ h ↦ ZFSet.mem_insert_of_mem γ h) ((stage S hγ).le_refl u hP)
  refine ⟨h1.mem_left, (congrArg (· ∈ K) (res_self hP)).mpr hu, fun h ↦ ?_⟩
  exact (ZFSet.mem_irrefl γ (((mem_csIterP S hi).mp hP).2.2.1 h)).elim

/-- **The successor step.** -/
theorem extendsAt_succ (hI : T.IsIn M.carrier) (hBd : BadName S h₀ O Bd) (hJ : MergesR T R O J)
    (hprop : CSIterAllProper M S)
    (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (hstep : β₀ ⊆ γ → ∀ {θ N : ZFSet.{u}} K (hK : IsGeneric (stage S hγ) K),
      Ctx S hs T R O J z θ N → γ ∈ N →
        Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
        ∃ ζ ∈ genericSubmodel (stage S hγ) N K,
          OneStepR (M.extend _ hK) (systemAt T β₀ Bd K) R
            ((csIterStageQ M S hγ).eval hK) ζ)
    (ih : ExtendsAt S T β₀ Bd R O J z (ZFSet.mem_insert_of_mem _ hγ)) :
    ExtendsAt S T β₀ Bd R O J z hs := by
  intro θ N k q p W D E Z c A hk hbk hkb hkN hq hG B
  have hm := A.model
  have hi := ZFSet.mem_insert_of_mem κ hγ
  by_cases hks : k = insert γ γ
  · subst k
    refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG, fun v hvr hvp hf ↦ ?_⟩
    · rwa [res_self B.cond] at hv
    · have hr := B.reads
      rw [res_self B.cond] at hr hvp
      rw [res_self hvr.mem_left] at hvp hf
      exact hr.free (fun _ _ _ ↦ hBd.mono) (fun r hr ↦ res_self hr) B.table B.demand hvp hf
  have hkg : k ⊆ γ := by
    intro x hx
    rcases ZFSet.mem_insert_iff.mp (hkb hx) with rfl | hxg
    · refine (hks (ZFSet.ext fun z ↦ ⟨fun hz ↦ hkb hz, fun hz ↦ ?_⟩)).elim
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact hx
      · exact (csIter_isOrdinal S hk).isTransitive _ hx hz'
    · exact hxg
  have hsN := csIter_reflect_ord S hm.mem hm.regular hm.omega hm.elem hs A.has.carrier
  have hγN := predecessor hm hsN
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have Aγ := A.stage hi hγs hγN
  have Ak := A.stage hk hkb hkN
  have hpγN := hm.restrict_mem B.cond_mem hγN
  have hpγ : restrict p γ ∈ (stage S hγ).P := res_mem hi B.cond
  -- Divide the problem at the stage `γ`.
  obtain ⟨F, hFN, hF, hFr, hFk⟩ := exists_divide_mem hm Ak.has Aγ.has A.has hkN hγN hkg
    (proj_stage S hk hi hkg) (proj_stage S hi hs hγs) A.sys.A B.small_mem B.table B.table_mem
    B.values B.values_mem B.cond B.cond_mem (hm.restrict_mem B.cond_mem hkN) hpγN B.reads
  obtain ⟨e, he, hGe, hfree⟩ := ih Aγ hk hbk hkg hkN hq hG (p := restrict p γ) (D := F) (E := E)
    { B with
      cond := hpγ
      cond_mem := hpγN
      table := hF
      table_mem := hFN
      reads := by rwa [restrict_restrict_of_subset hkg] }
  have heP := he.2.1.1
  -- The conditions for the choice of the last value.
  obtain ⟨X, hX, hXP, hXd, hXG⟩ := exists_works_set (P := P S hs) (R := R) hm.elem.1
    (hm.trans A.rates) hI hBd.definable
  let p' := restrict p γ
  have hγM := csIter_mem_M S hi
  have hP := (P S hs).P_mem
  have hPγ := (stage S hγ).P_mem
  have hle := definable_le (P S hs)
  have hleγ := definable_le (stage S hγ)
  have hbad := hBd.definable
  have hAM := hI.A
  have hpM := hm.trans B.cond_mem
  have hp'M : p' ∈ M.carrier := hm.trans hpγN
  have hFM := hm.trans hFN
  have hDM := hm.trans B.table_mem
  have hZM := hm.trans B.demand_mem
  have fF {u : ZFSet.{u}} : FreeV S hi (BadAt β₀ Bd) F Z u ↔
      FreeOn (stage S hγ) (BadAt β₀ Bd) F Z u :=
    freeV_iff hFM
  have fD {u : ZFSet.{u}} : FreeV S hs (BadAt β₀ Bd) D Z u ↔
      FreeOn (P S hs) (BadAt β₀ Bd) D Z u :=
    freeV_iff hDM
  let X' := ZFSet.sep (fun s ↦ γ ∈ dom s ∧ Resp S hγ hs (BadAt β₀ Bd) p p' F D Z s) X
  have hX' : X' ∈ M.carrier :=
    sep_mem_of_definable (by unfold Resp FreeV; zfdef [hle, hleγ, hbad]) hX
  have hresp {s s' : ZFSet.{u}} (h : Resp S hγ hs (BadAt β₀ Bd) p p' F D Z s)
      (hs' : (P S hs).Le s' s) :
      Resp S hγ hs (BadAt β₀ Bd) p p' F D Z s' := fun v hv hvs ↦ h v hv (hvs.trans hs')
  have hdense (K) (hK : IsGeneric (stage S hγ) K) (heK : e ∈ K) :
      ∃ s ∈ X', γ ∈ dom s ∧ restrict s γ ∈ K := by
    obtain ⟨Y, hYN, hY⟩ := exists_last (hs := hs) hm hγN
      (csIter_reflect_twoStep S hm.mem hm.regular hm.omega hs A.power hm.elem
        A.has.carrier A.has.order (ZFSet.mem_insert γ γ) hγN).1 A.has.carrier
      (elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hγN⟩)
    obtain ⟨H, hH, hW, hpG, hfr⟩ := exists_good_join hBd (hbk.trans hkg) A hI hprop hγN hK he.2.1
      heK hGe (hstep (hbk.trans hkg) K hK A hγN) B.cond B.cond_mem B.rated B.small_mem B.table
      B.table_mem hF hFN B.demand hFr
    have hJG := join_isGeneric hK hH hY (hm.trans hYN)
    obtain ⟨s₀, h0, h0X⟩ := (hXG _ hJG).mp hW
    -- It suffices to find a condition respecting the demands.
    have key : ∃ s ∈ join S hs K H, Resp S hγ hs (BadAt β₀ Bd) p p' F D Z s := by
      by_cases hpK : p' ∈ K
      · obtain ⟨s₁, h1, h1p, -⟩ := hJG.directed (hpG hpK) (hpG hpK)
        by_cases hu : ∃ u ∈ K, FreeOn (stage S hγ) (BadAt β₀ Bd) F Z u
        · obtain ⟨u, hu, huf⟩ := hu
          obtain ⟨s₂, h2, h3, -⟩ := hJG.meets_definable_denseBelow hJG.one_mem
            (Q := fun s ↦ FreeV S hs (BadAt β₀ Bd) D Z s ∨
              ∃ z ∈ Z, ∃ a ∈ T.A, ZFSet.pair s (ZFSet.pair z a) ∈ D ∧ BadAt β₀ Bd s a)
            (by unfold FreeV; zfdef [hle, hbad]) fun v hv _ ↦ by
              by_cases h : FreeV S hs (BadAt β₀ Bd) D Z v
              · exact ⟨v, hv, (P S hs).le_refl v hv, .inl h⟩
              rw [fD] at h
              unfold FreeOn at h
              push Not at h
              obtain ⟨w, hw, y, hy, a, ha, hab⟩ := h
              exact ⟨w, hw.mem_left, hw, .inr ⟨y, hy, a, (B.table.mem ha).2.2, ha, hab⟩⟩
          have h3 := fD.mp (h3.resolve_right fun ⟨y, hy, a, _, ha, hab⟩ ↦
            hfr hpK u hu huf s₂ h2 y hy a ha hab)
          obtain ⟨s, h4, h5, h6⟩ := hJG.directed h1 h2
          exact ⟨s, h4, fun v _ hvs v' _ _ _ ↦ ⟨hvs.trans (h5.trans h1p), fun _ ↦
            fD.mpr (h3.mono (hvs.trans h6))⟩⟩
        · obtain ⟨u, hu', h2, -⟩ := hK.meets_definable_denseBelow hK.one_mem
            (Q := fun u ↦ FreeV S hi (BadAt β₀ Bd) F Z u ∨
              ∀ u' ∈ (stage S hγ).P, (stage S hγ).Le u' u → ¬ FreeV S hi (BadAt β₀ Bd) F Z u')
            (by unfold FreeV; zfdef [hleγ, hbad]) fun v hv _ ↦ by
              by_cases h : ∃ u' ∈ (stage S hγ).P, (stage S hγ).Le u' v ∧
                  FreeV S hi (BadAt β₀ Bd) F Z u'
              · obtain ⟨u', h1, h2, h3⟩ := h
                exact ⟨u', h1, h2, .inl h3⟩
              · exact ⟨v, hv, (stage S hγ).le_refl v hv, .inr fun u' h1 h2 h3 ↦ h ⟨u', h1, h2, h3⟩⟩
          have h2 := h2.resolve_left fun h ↦ hu ⟨u, hu', fF.mp h⟩
          obtain ⟨s, h4, h5, h6⟩ := hJG.directed h1 (mem_join hu' hK)
          refine ⟨s, h4, fun v _ hvs v' hv' he' _ ↦ ⟨hvs.trans (h5.trans h1p), fun hf ↦ ?_⟩⟩
          subst he'
          exact (h2 _ hv' (proj_le hi (hvs.trans h6) (hK.subset hu')) hf).elim
      · obtain ⟨u, hu, h2, -⟩ := hK.meets_definable_denseBelow hK.one_mem
          (Q := fun u ↦ (stage S hγ).Le u p' ∨ ∀ u' ∈ (stage S hγ).P, (stage S hγ).Le u' u →
            ¬ (stage S hγ).Le u' p') (by zfdef [hleγ]) fun v hv _ ↦ by
            by_cases h : ∃ u' ∈ (stage S hγ).P, (stage S hγ).Le u' v ∧ (stage S hγ).Le u' p'
            · obtain ⟨u', h1, h2, h3⟩ := h
              exact ⟨u', h1, h2, .inl h3⟩
            · exact ⟨v, hv, (stage S hγ).le_refl v hv, .inr fun u' h1 h2 h3 ↦ h ⟨u', h1, h2, h3⟩⟩
        have h2 := h2.resolve_left fun h ↦ hpK (hK.upward hu hpγ h)
        refine ⟨u, mem_join hu hK, fun v _ hvs v' hv' he' hvp ↦ ?_⟩
        subst he'
        exact (h2 _ hv' (proj_le hi hvs (hK.subset hu)) hvp).elim
    obtain ⟨s₁, h1, h1r⟩ := key
    obtain ⟨s₂, h2, h3, h4⟩ := hJG.directed h0 h1
    obtain ⟨s, h5, h6, h7⟩ := exists_active hK hH h2
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hXd _ h0X _ (h6.trans h3), h7, hresp h1r (h6.trans h4)⟩, h7,
      h5.2.1⟩
  obtain ⟨σ, hσ, hσK⟩ := exists_last_name heP hX' (fun s h ↦ hXP s (ZFSet.mem_sep.mp h).1) hdense
  obtain ⟨hr, hre, hra⟩ := csIter_succ_insert S hγ hs hσ
  have hrd : γ ∈ dom (insert (ZFSet.pair γ σ) e) := mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩
  set r := insert (ZFSet.pair γ σ) e with hrdef
  have hmeet (G) (hG : IsGeneric (P S hs) G) (hrG : r ∈ G) : ∃ s ∈ G, s ∈ X' := by
    let s : CSIterSucc.Stage.{u} := ⟨M, κ, S, γ, hγ, hs, G, hG⟩
    have hrG' : r ∈ s.J := hrG
    have heK : e ∈ s.K := hre ▸ s.restrict_mem hrG'
    have hσH : val s.K σ ∈ s.H := hra ▸ s.coord_mem hrG' hrd
    obtain ⟨t, ht, -, htK, hv⟩ := hσK s.K s.hK heK
    exact ⟨t, (s.mem_J_iff (hXP t (ZFSet.mem_sep.mp ht).1)).mpr ⟨htK, fun _ ↦ hv ▸ hσH⟩, ht⟩
  have hworks (G) (hG : IsGeneric (P S hs) G) (hrG : r ∈ G) :
      Works (P S hs) T (BadAt β₀ Bd) R N G := by
    obtain ⟨s, hs', h⟩ := hmeet G hG hrG
    exact (hXG G hG).mpr ⟨s, hs', (ZFSet.mem_sep.mp h).1⟩
  have hbelow {v : ZFSet.{u}} (hv : (P S hs).Le v r) (hvp : (P S hk).Le (restrict v k)
      (restrict p k)) : (stage S hγ).Le (restrict v γ) e ∧
        (stage S hγ).Le (restrict v γ) (restrict p γ) := by
    have h1 := csIter_le_restrict S hi hs hv
    rw [hre] at h1
    refine ⟨h1, he.2.2 _ h1.mem_left h1 ?_⟩
    rw [restrict_restrict_of_subset hkg]
    have h2 := csIter_le_restrict_self S hk hi hkg h1.mem_left
    rw [restrict_restrict_of_subset hkg] at h2
    exact h2.trans (lift_le hi hkg hvp)
  refine ⟨r, ⟨?_, ?_, fun v hv hve hvp ↦ ?_⟩, ?_, fun v hvr hvp hf ↦ ?_⟩
  · rw [← restrict_restrict_of_subset hkg, hre, he.1]
  · exact isNGeneric_of_generic hm A.has hr fun G hG hrG ↦ (hworks G hG hrG).gen
  · obtain ⟨-, hvc⟩ := hbelow hve (proj_le hk hvp (res_mem hk B.cond))
    refine le_of_tail hv B.cond hvc ?_
    intro δ hd hn hδ _ K hK hvK
    have heq : δ = γ := (ZFSet.mem_insert_iff.mp hd).resolve_right hn
    subst δ
    obtain ⟨hdv, hlev⟩ := eval_le hve hd hrd hK hvK
    rw [hra] at hlev
    refine ⟨hdv, hlev.trans ?_⟩
    have h1 := csIter_le_restrict S hi hs hve
    rw [hre] at h1
    obtain ⟨s, hsX, hsd, hsK, hsv⟩ := hσK K hK (hK.upward hvK heP h1)
    obtain ⟨hsX, -, hsr⟩ := ZFSet.mem_sep.mp hsX
    have hsP := hXP s hsX
    have hsl := (last_le (hγ := hγ) hK ((P S hs).le_refl s hsP) hsd hsK).2
    obtain ⟨t, ht, -, htd, htK, htv, hta⟩ :=
      exists_common (hγ := hγ) hK hsP hsd hsK hsP hsd hsK hvK hsl
    have htp := (hsr t ht.mem_left ht _ htv.mem_left rfl (htv.trans hvc)).1
    have h2 := (last_le (hγ := hγ) hK htp hδ htK).2
    rwa [hta, hsv] at h2
  · exact goodAt_of_generic hm A.has A.sys hI hBd.definable A.rates A.up A.index hJ
      (fun w a b h ↦ hBd.up _ a b h) (fun _ _ _ ↦ hBd.mono)
      (fun G hG hrG ↦ (hworks G hG hrG).avoid) fun G hG hrG ↦ (hworks G hG hrG).catch_
  · obtain ⟨h1, h2⟩ := hbelow hvr hvp
    have hfγ := hfree (restrict v γ) h1
      (by rwa [restrict_restrict_of_subset hkg, restrict_restrict_of_subset hkg])
      (by rwa [restrict_restrict_of_subset hkg])
    intro w hw y hy a ha hwa
    obtain ⟨G, hG, hwG⟩ := exists_generic M (P S hs) hw.mem_left
    obtain ⟨s, hsG, hsX⟩ := hmeet G hG (hG.upward hwG hr (hw.trans hvr))
    obtain ⟨t, -, htw, hts⟩ := hG.directed hwG hsG
    have h3 := csIter_le_restrict S hi hs (htw.trans hw)
    have h4 := ((ZFSet.mem_sep.mp hsX).2.2 t htw.mem_left hts _ h3.mem_left rfl (h3.trans h2)).2
      (fF.mpr (hfγ.mono h3))
    exact fD.mp h4 t ((P S hs).le_refl t htw.mem_left) y hy a (B.table.down htw ha)
      (hBd.mono htw hwa)

/-- **Extension of good conditions at all stages from `β₀` on**, for an iteration of limit length
and a set of bad tests given at the stage `β₀`. The iterands from `β₀` on have the one-step
property for the interpretation of this set. -/
theorem extendsAt_all (hI : T.IsIn M.carrier) (hBd : BadName S h₀ O Bd) (hJ : MergesR T R O J)
    (hprop : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hstep : ∀ {γ θ N : ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ), β₀ ⊆ γ →
      ∀ K (hK : IsGeneric (stage S hγ) K), Ctx S hs T R O J z θ N → γ ∈ N →
        Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
          ∃ ζ ∈ genericSubmodel (stage S hγ) N K, OneStepR (M.extend _ hK) (systemAt T β₀ Bd K) R
            ((csIterStageQ M S hγ).eval hK) ζ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ExtendsAt S T β₀ Bd R O J z hα :=
  extendsAt_of_succ hI hBd hJ hlim (fun γ hγ ih ↦ extendsAt_succ hI hBd hJ hprop hγ
    (ZFSet.mem_insert_of_mem _ (hlim γ hγ)) (fun h ↦ hstep hγ _ h) ih)
    hα

end Relative

/-! ### Bad tests in the model -/

/-- For preservation through an iteration it suffices to be able to merge tests at
all sufficiently late indices. At the earlier indices it is enough to have a test
of the right size. -/
structure EventuallyMerges (T : TestSystem.{u}) (R O J : ZFSet.{u}) : Prop where
  up : ∀ a b, ZFSet.pair a b ∈ O → b ∉ T.bad → a ∉ T.bad
  relative : Relative.MergesR T R O J

/-- Systems admitting mergers at every index satisfy the eventual requirement. -/
theorem MergesR.eventually (h : MergesR T R O J) : EventuallyMerges T R O J :=
  ⟨h.up, h.relative⟩

/-- The set which makes the bad tests of `T` bad from the first stage on. -/
private noncomputable def base (T : TestSystem.{u}) : ZFSet.{u} := ZFSet.prod {∅} T.bad

private theorem badAt_base : BadAt ∅ (base T) = fun _ a ↦ a ∈ T.bad := by
  funext w a
  unfold BadAt base
  rw [restrict_empty_right, ZFSet.pair_mem_prod]
  exact propext ⟨fun h ↦ h.2, fun h ↦ ⟨ZFSet.mem_singleton.mpr rfl, h⟩⟩

private theorem systemAt_base (hK : ∃ t, t ∈ K) : systemAt T ∅ (base T) K = T := by
  have h : (systemAt T ∅ (base T) K).bad = T.bad := by
    ext a
    rw [mem_systemAt_bad, badAt_base]
    exact ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ hK.imp fun _ ht ↦ ⟨ht, h⟩⟩
  exact congrArg (fun b ↦ { T with bad := b }) h

private theorem zero_mem (S : CSIterSpec M κ) : (∅ : ZFSet.{u}) ∈ insert κ κ := by
  rcases ZFSet.isOrdinal_empty.mem_trichotomous S.κ_ord with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact ZFSet.mem_insert_iff.mpr (.inl h)
  · exact (ZFSet.notMem_empty _ h).elim

private theorem badName_base (S : CSIterSpec M κ) (hI : T.IsIn M.carrier)
    (hJ : EventuallyMerges T R O J) : BadName S (zero_mem S) O (base T) where
  mem := prod_mem (singleton_mem (trans (omega_mem (M := M.carrier)) (zfNat_mem_omega 0))) hI.bad
  down t t' a hle h := by
    obtain ⟨-, ha⟩ := ZFSet.pair_mem_prod.mp h
    refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr ?_, ha⟩
    rw [← res_self hle.mem_left, restrict_empty_right]
  up t a b h h1 := by
    obtain ⟨ht, ha⟩ := ZFSet.pair_mem_prod.mp h1
    exact ZFSet.pair_mem_prod.mpr ⟨ht, not_not.mp fun hb ↦ hJ.up a b h hb ha⟩

/-- The absolute notion is the case of the first stage. -/
private theorem extendsAt_iff {α : ZFSet.{u}} {hα : α ∈ insert κ κ} :
    ExtendsAt S T R O J z hα ↔ Relative.ExtendsAt S T ∅ (base T) R O J z hα := by
  unfold ExtendsAt Relative.ExtendsAt
  simp only [badAt_base]
  exact ⟨fun h _ _ _ _ _ _ _ _ _ _ A hβ _ ↦ h A hβ,
    fun h _ _ _ _ _ _ _ _ _ _ A hβ ↦ h A hβ (ZFSet.empty_subset _)⟩

/-- **The limit step**, including the empty iteration. -/
theorem extendsAt_limit {β : ZFSet.{u}} {hβ : β ∈ insert κ κ} (hI : T.IsIn M.carrier)
    (hJ : EventuallyMerges T R O J) (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S T R O J z hl) :
    ExtendsAt S T R O J z hβ :=
  extendsAt_iff.mpr (Relative.extendsAt_limit hI (badName_base S hI hJ) hJ.relative hlim
    fun l hl h ↦ extendsAt_iff.mp (ih l hl h))

/-- **The successor step.** -/
theorem extendsAt_succ (hI : T.IsIn M.carrier) (hJ : EventuallyMerges T R O J)
    (hprop : CSIterAllProper M S)
    (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (hstep : ∀ {θ N : ZFSet.{u}} K (hK : IsGeneric (stage S hγ) K), Ctx S hs T R O J z θ N →
      γ ∈ N → Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
        ∃ ζ ∈ genericSubmodel (stage S hγ) N K,
          OneStepR (M.extend _ hK) T R ((csIterStageQ M S hγ).eval hK) ζ)
    (ih : ExtendsAt S T R O J z (ZFSet.mem_insert_of_mem _ hγ)) : ExtendsAt S T R O J z hs :=
  extendsAt_iff.mpr (Relative.extendsAt_succ hI (badName_base S hI hJ) hJ.relative hprop hγ hs
    (fun _ _ _ K hK A hγN m ↦ (systemAt_base ⟨_, hK.one_mem⟩).symm ▸ hstep K hK A hγN m)
    (extendsAt_iff.mp ih))

/-- **Extension of good conditions at all stages**, for an iteration of limit length whose iterands
have the one-step property. -/
theorem extendsAt_all (hI : T.IsIn M.carrier) (hJ : MergesR T R O J) (hprop : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hstep : ∀ {γ θ N : ZFSet.{u}} (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ) K
      (hK : IsGeneric (stage S hγ) K), Ctx S hs T R O J z θ N → γ ∈ N →
        Model (M.extend _ hK).carrier θ (genericSubmodel (stage S hγ) N K) →
          ∃ ζ ∈ genericSubmodel (stage S hγ) N K,
            OneStepR (M.extend _ hK) T R ((csIterStageQ M S hγ).eval hK) ζ)
    {α : ZFSet.{u}} (hα : α ∈ insert κ κ) : ExtendsAt S T R O J z hα :=
  extendsAt_iff.mpr (Relative.extendsAt_all hI (badName_base S hI hJ.eventually) hJ.relative
    hprop hlim
    (fun hγ hs _ K hK A hγN m ↦ (systemAt_base ⟨_, hK.one_mem⟩).symm ▸ hstep hγ hs K hK A hγN m) hα)

end TopologyByExample.Forcing.RandomGuess
