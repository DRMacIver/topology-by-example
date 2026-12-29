/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Mix
public import TopologyByExample.Forcing.MarkedTree.Projection
public import TopologyByExample.Forcing.Iteration.LabelledFusion.Limit
import TopologyByExample.Forcing.TestSystems.Stages

/-!
# Paired masters at a limit stage

Use one task per set in the first elementary submodel, treating it as a table
of conditions and ordinals and also meeting it if dense. In the negative case
of a table decision, the label is conditional on a prefix condition.

The label construction adapts the argument for guarded masters written by
Claude (Anthropic's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PPointLimit.Setup RandomGuess ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {θ N N' h i j δ A q q' k l β w B p v s γ : ZFSet.{u}}
  {hk : k ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

variable {W f : ZFSet.{u}}

/-- A frame with a marked ordinal and its possible ancestors. -/
structure Context (S : CSIterSpec M (aleph2In M.carrier)) (θ N N' h i j δ A : ZFSet.{u}) : Prop
    extends Frame S θ N N' h i j where
  card : aleph1In M.carrier ∈ N
  height : δ ∈ aleph1In M.carrier
  mem : A ∈ M.carrier
  sub : A ⊆ N

theorem Context.model (C : Context S θ N N' h i j δ A) : Model M.carrier θ N :=
  ⟨C.iso.mem, C.iso.regular, C.iso.large, C.iso.left⟩

/-- The property needed for induction over the length of an iteration. -/
def Extends (S : CSIterSpec M (aleph2In M.carrier)) (N h i δ A : ZFSet.{u})
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) : Prop :=
  ∀ {k q p} (hk : k ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)), k ⊆ β → k ∈ N →
    IsNGenericIn M.carrier (P S hk) N q → Paired S N h i δ A hk q →
    p ∈ N → p ∈ (P S hβ).P →
    ∃ r, Master (P S hβ) N k q p r ∧ Paired S N h i δ A hβ r

namespace Limit

private def Moving (S : CSIterSpec M (aleph2In M.carrier)) (N h i W : ZFSet.{u}) : Prop :=
  ∀ β r, ZFSet.pair β r ∈ W ↔
    β ∈ insert i i ∧ r ∈ csIterP M S (aleph2In M.carrier) ∧ MovesUpTo S N h i β r

private def Good (S : CSIterSpec M (aleph2In M.carrier)) (N δ A w W n q : ZFSet.{u}) : Prop :=
  ∃ k ∈ M.carrier, ∃ X ∈ M.carrier, ∃ L ∈ M.carrier,
    AtS S w n k X L ∧ KeepsRaw X L N δ A q ∧ ZFSet.pair k q ∈ W

private theorem good_iff (hW : Moving S N h i W) (H : StageSequence S hβ θ N w)
    (hβi : β ⊆ i) (n : ℕ) (hi : stage w n ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hq : q ∈ (P S hi).P) :
    Good S N δ A w W (zfNat n) q ↔ Paired S N h i δ A hi q := by
  constructor
  · rintro ⟨k, -, X, -, L, -, h, hg, hm⟩
    obtain ⟨rfl, rfl, rfl⟩ := h.eq H.func hi
    exact ⟨hg, ((hW _ _).mp hm).2.2⟩
  · exact fun hg ↦ ⟨_, csIter_mem_M S hi, _, (P S hi).P_mem, _, (P S hi).le_mem,
      atS_stage H.func hi, hg.1, (hW _ _).mpr ⟨ZFSet.mem_insert_of_mem _ (hβi (H.info n).2),
        csIterP_mono S (csIter_mem_M S hi) aleph2In_mem (csIter_subset_kappa S hi) hq, hg.2⟩⟩

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}

private def labels (Q : ForcingPoset V) (N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (N ∩ Q.P) {∅}

private theorem pair_labels {y : ZFSet.{u}} :
    ZFSet.pair s y ∈ labels Q N ↔ s ∈ N ∧ s ∈ Q.P ∧ y = ∅ := by
  simp [labels, and_assoc]

private def Pre (Q : ForcingPoset V) (N δ A f n x t : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ZFSet.pair n D ∈ f → ∀ s ∈ Q.P, x = ZFSet.pair s ∅ → Handles Q δ A D s t

private def Sup (Q : ForcingPoset V) (N δ A f n x t : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega, n = insert m m → Pre Q N δ A f m x t

private def Ref (Q : ForcingPoset V) (N f n x _x : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ZFSet.pair n D ∈ f → ∀ s ∈ Q.P, x = ZFSet.pair s ∅ → Q.IsDense D → s ∈ D

private theorem pre_mono {n x t t' : ZFSet.{u}} (h : Pre Q N δ A f n x t)
    (hle : Q.Le t' t) : Pre Q N δ A f n x t' := fun D hd hn s hs he ↦
  (h D hd hn s hs he).mono hle

private theorem sup_zero (Q : ForcingPoset V) (N δ A f x t : ZFSet.{u}) :
    Sup Q N δ A f (zfNat 0) x t :=
  fun m _ h ↦ (ZFSet.notMem_empty m (h.symm ▸ ZFSet.mem_insert m m : m ∈ zfNat 0)).elim

private theorem sup_succ {n : ℕ} {x t : ZFSet.{u}} (h : Pre Q N δ A f (zfNat n) x t) :
    Sup Q N δ A f (zfNat (n+1)) x t := by
  intro m hm hnm
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain rfl := Nat.succ.inj (zfNat_injective (a₁ := n+1) (a₂ := m+1) hnm)
  exact h

private theorem rules (C : Context S θ N N' h i j δ A)
    (hβi : β ⊆ i) (hβN : β ∈ N) (H : StageSequence S hβ θ N w)
    (hWM : W ∈ M.carrier) (hW : Moving S N h i W)
    (hf : f ∈ M.carrier) (hfs : IsSurjection ZFSet.omega N f)
    (ih : ∀ l (hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      l ∈ β → l ∈ N → Extends S N h i δ A hl) :
    Rules S hβ θ N w (labels (P S hβ) N) (Good S N δ A w W)
      (Sup (P S hβ) N δ A f) (Pre (P S hβ) N δ A f) (Ref (P S hβ) N f)
      (BranchMix S w (Good S N δ A w W)) := by
  have hm := C.model
  have hN := hm.elem.1
  have hg := csIterGraph_mem S
  have hA := C.mem
  have hδ := trans aleph1In_mem C.height
  have hw := H.mem
  have h0 : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hβN⟩
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hpre : Definable3 M.carrier (Pre (P S hβ) N δ A f) := by
    unfold Pre Handles ForcingPoset.Le
    zfdef
  refine { H with
    labels := prod_mem (inter_mem hN hP) (singleton_mem (empty_mem _))
    labels_sub := fun x hx ↦ by
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain rfl := ZFSet.mem_singleton.mp hy
      exact hm.pair (ZFSet.mem_inter.mp hs).1 h0
    label := fun x hx ↦ by
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain rfl := ZFSet.mem_singleton.mp hy
      exact ⟨s, (ZFSet.mem_inter.mp hs).2, (ZFSet.mem_inter.mp hs).1, ∅, empty_mem _, rfl⟩
    goodDef := by unfold Good AtS KeepsRaw; zfdef
    supDef := by unfold Sup; zfdef [hpre]
    preDef := hpre
    refDef := by unfold Ref ForcingPoset.IsDense ForcingPoset.Le; zfdef
    preMono := fun h hv ↦ pre_mono h hv
    supMono := fun h hv m hm he ↦ pre_mono (h m hm he) hv
    mixed := ?_
    refine_ := ?_
    extend := ?_ }
  · intro n hn hl q q' B hq hq' he hB hd hb
    subst q
    refine (good_iff hW H hβi _ hl hq').mpr
      (paired_of_branches C.toFrame (hβi (H.info n).2) (H.info n).1 (H.grow n)
        ((good_iff hW H hβi n hn (res_mem hn hq')).mp hq) hq' rfl hB hd fun a ha ↦ ?_)
    obtain ⟨e, he, hg, h⟩ := hb a ha
    exact ⟨e, he, (good_iff hW H hβi _ hl he).mp hg, h⟩
  · intro n hn q s y a hq hG hs haq has _
    obtain ⟨hsN, hsP, rfl⟩ := pair_labels.mp hs
    have hQ := C.stage₁ hβ hβN
    have hP' := C.stage₁ hn (H.info n).1
    have hD := apply_mem_codomain hfs.1 (zfNat_mem_omega n)
    obtain ⟨a', s', haa, hs', hle, has', h₂, h₁⟩ := extend_projection hm
      ⟨hP'.1, hP'.2.1⟩ ⟨hQ.1, hQ.2.1⟩ (H.info n).1 (proj_stage S hn hβ (H.sub n))
      (fun huv ht ↦ proj_le hn huv ht) C.card C.height C.sub hq
      ((good_iff hW H hβi _ hn hq.1).mp hG).1 hD hsN hsP haq has
    refine ⟨a', s', ∅, haa, pair_labels.mpr ⟨hs', hle.mem_left, rfl⟩,
      hle, has', ?_, ?_⟩
    · intro D _ hD' u _ he
      obtain rfl := (ZFSet.pair_inj.mp he).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hfs.1) hD']
      exact h₂
    · intro D _ hD' u _ he
      obtain rfl := (ZFSet.pair_inj.mp he).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hfs.1) hD']
      exact h₁
  · intro n hn hl q s y a hq hG hs _
    obtain ⟨hsN, hsP, rfl⟩ := pair_labels.mp hs
    obtain ⟨e, he, hem⟩ := ih _ hl (H.info (n + 1)).2 (H.info (n + 1)).1 hn (H.grow n)
      (H.info n).1 hq ((good_iff hW H hβi _ hn hq.1).mp hG)
      (hm.restrict_mem hsN (H.info (n + 1)).1) (res_mem hl hsP)
    refine ⟨e, he, (good_iff hW H hβi _ hl he.2.1.1).mpr hem, fun v hv _ _ hpre ↦ ?_⟩
    exact sup_succ (pre_mono hpre
      (lift_le hβ (H.sub (n+1)) (csIter_le_restrict_self S hn hl (H.grow n) hv)))

private theorem moves_limit (F : Frame S θ N N' h i j) (H : StageSequence S hβ θ N w)
    {r : ZFSet.{u}} (hr : r ∈ (P S hβ).P)
    (hm : ∀ n, MovesUpTo S N h i (stage w n) (restrict r (stage w n))) :
    MovesUpTo S N h i β r := by
  intro γ hγ hγi hγN hγβ
  have hγ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hγ
  apply F.moves_of_coord hγi hγN (res_mem hγ' hr)
  intro ε _ hεγ hεN
  obtain ⟨n, hn⟩ := H.cof ε hεN (hγβ hεγ)
  left
  intro ζ hζ hζi hζN hζε
  have hζs : ζ ⊆ stage w n := hζε.trans (fun z hz ↦
    (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e.symm ▸ hn)
      (fun hz ↦ (csIter_isOrdinal S (H.index n)).isTransitive _ hn hz))
  have hζγ : ζ ⊆ γ := hζε.trans (fun z hz ↦
    (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e.symm ▸ hεγ)
      (fun hz ↦ (csIter_isOrdinal S hγ').isTransitive _ hεγ hz))
  have h := hm n ζ hζ hζi hζN hζs
  rw [restrict_restrict_of_subset hζγ]
  rwa [restrict_restrict_of_subset hζs] at h

/-- The limit step of the paired master induction, including the empty iteration. -/
theorem extends_limit (C : Context S θ N N' h i j δ A) (hβi : β ⊆ i) (hβN : β ∈ N)
    (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      l ∈ β → l ∈ N → Extends S N h i δ A hl) :
    Extends S N h i δ A hβ := by
  intro k q p hk hkb hkN hq hG hpN hp
  have hm := C.model
  have hN := hm.elem.1
  have hb := csIter_isOrdinal S hβ
  rcases (csIter_isOrdinal S hk).mem_trichotomous hb with hlt | rfl | hgt
  · obtain ⟨w, H, hz⟩ := StageSequence.exists_start S hβ hm hlim hlt hkN
    obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hN omega_mem hkN hm.elem.2.1
    subst k
    obtain ⟨W, hWM, hW⟩ := C.exists_moving
    have L := rules C hβi hβN H hWM hW hf hfs ih
    have h0 : (∅ : ZFSet.{u}) ∈ N :=
      elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hβN⟩
    obtain ⟨r, hrP, hres, hbelow, htrace, hr⟩ := L.exists_fusion_trace (p := p) (q₀ := q) hq
      ((good_iff hW H hβi _ hk hq.1).mpr hG) (pair_labels.mpr ⟨hpN, hp, rfl⟩)
      (pair_labels.mpr ⟨hpN, hp, rfl⟩) (pair_labels.mpr ⟨h0, (P S hβ).one_mem_P, rfl⟩)
      (fun _ _ ↦ sup_zero _ _ _ _ _ _ _) (fun _ _ ↦ sup_zero _ _ _ _ _ _ _)
    have key (G) (hGg : IsGeneric (P S hβ) G) (hrG : r ∈ G) (D) (hD : D ∈ N) :
        ∃ s ∈ N, s ∈ G ∧ ((P S hβ).IsDense D → s ∈ D) ∧
          ∃ t ∈ G, Handles (P S hβ) δ A D s t := by
      obtain ⟨x, h1, h2, h3, h4, -⟩ := hr G hGg hrG
      obtain ⟨n, hn, hnf⟩ := hfs.2 D hD
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨s, hs, y, hy, hx⟩ := ZFSet.mem_prod.mp (h1 (n + 1))
      obtain rfl := ZFSet.mem_singleton.mp hy
      obtain ⟨hsN, hsP⟩ := ZFSet.mem_inter.mp hs
      obtain ⟨t, ht, -, hs⟩ := h4 (n + 1)
      exact ⟨s, hsN, h2 _ _ _ hx, h3 n D hD hnf s hsP hx, t, ht,
        hs _ (zfNat_mem_omega n) rfl D hD hnf s hsP hx⟩
    obtain ⟨hp₀, hl₀, -⟩ := C.stage₁ hβ hβN
    refine ⟨r, ⟨hres, isNGeneric_of_generic hm ⟨hp₀, hl₀⟩ hrP fun G hGg hrG D hD hDd ↦ ?_,
      fun v _ hvr hvp ↦ hbelow v hvr (proj_le hk hvp (res_mem hk hp))⟩, ?_,
      moves_limit C.toFrame H hrP fun n ↦
        ((good_iff hW H hβi n (H.index n) (res_mem _ hrP)).mp (htrace n)).2⟩
    · obtain ⟨s, hsN, hs, hDs, -⟩ := key G hGg hrG D hD
      exact ⟨s, hsN, hs, s, hDs hDd, .refl (hGg.subset hs)⟩
    intro D hD p hp hd v hv hvr hvp
    obtain ⟨G, hGg, hvG⟩ := exists_generic M (P S hβ) hv
    obtain ⟨s, -, hs, -, t, ht, h⟩ := key G hGg (hGg.upward hvG hrP hvr) D hD
    obtain ⟨u, hu, huv, hus⟩ := hGg.directed hvG hs
    rcases h with ⟨a, ha, z, hz, hza, hsz⟩ | h
    · exact ⟨a, ha, z, hz, hza, u, hGg.subset hu, huv, hus.trans hsz⟩
    obtain ⟨b, hb, hbu, hbt⟩ := hGg.directed hu ht
    exact (h b (hGg.subset hb) (hbu.trans hus) hbt p hp (hbu.trans (huv.trans hvp)) hd).elim
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, hG⟩
    rwa [res_self hp] at hv
  · exact (ZFSet.mem_irrefl β (hkb hgt)).elim

end Limit

end TopologyByExample.Forcing.MarkedTree
