/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Demand
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Finitely many large nodes do not kill a large set of demands

Let `Z` be a set of demands with arbitrarily large index. Then there is a countable ordinal `d` such
that no finite set of nodes of `A` outside `d` kills all demands in `Z` from some index on. This is
where we use that `A` has no uncountable chains.

The proof is by induction on a bound for the size of the demands. If the conclusion fails, then for
each `d` some finite set `G` outside `d` kills all late demands. A member `r` of `G` is below nodes
of many demands. Remove such a node from each of these demands. By induction the late demands cannot
be killed without the removed nodes, so each finite set far outside which kills all late demands
has a member above `r`. The set `B` of all `r` with this property is unbounded, and each finite
antichain in `B` has at most as many members as a certain finite set. A largest antichain in
`B ∩ K`, for a countable elementary submodel `K`, gives an uncountable chain in `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A B X Y F G K a b c d r s t u v m n x Z θ 𝒢 : ZFSet.{u}}

/-- An elementary submodel which contains a relation contains witnesses for its members. -/
theorem _root_.TopologyByExample.Forcing.PPointLimit.Model.pick_rel (h : Model V θ K)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hY : Y ∈ K) (hR : ZFSet.pairSep R X Y ∈ K) (hx : x ∈ K)
    (hxX : x ∈ X) (he : ∃ y ∈ Y, R x y) : ∃ y ∈ K, y ∈ Y ∧ R x y := by
  obtain ⟨y, hy, hxy⟩ := he
  obtain ⟨z, hz, hzY⟩ := h.pick (h.section_mem hY hR hx)
    ⟨y, ZFSet.mem_sep.mpr ⟨hy, TreePoset.pair_mem_sep.mpr ⟨hxX, hy, hxy⟩⟩⟩
  obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hzY
  exact ⟨z, hz, h1, (TreePoset.pair_mem_sep.mp h2).2.2⟩

/-- A finite set of ordinary sets with a property which bounds the size has a largest instance. -/
private theorem exists_largest {P : Finset ZFSet.{u} → Prop} (h0 : P ∅) (N : ℕ)
    (h : ∀ S, P S → S.card ≤ N) : ∃ S, P S ∧ ∀ S', P S' → S'.card ≤ S.card := by
  classical
  have h1 := Nat.findGreatest_spec (P := fun n ↦ ∃ S, P S ∧ S.card = n) (Nat.zero_le N)
    ⟨∅, h0, rfl⟩
  obtain ⟨S, hS, hn⟩ := h1
  exact ⟨S, hS, fun S' hS' ↦ hn ▸ Nat.le_findGreatest (h S' hS') ⟨S', hS', rfl⟩⟩

/-- There is no unbounded set `B ⊆ A` whose members are all below members of the sets in `𝒢`
which are far enough outside, if there are finite sets in `𝒢` as far outside as we like. -/
private theorem no_cover (hT : IsTree V T A) (hB : B ∈ V) (hBA : B ⊆ A)
    (hu : ∀ b ∈ aleph1In V, ∃ s ∈ B, b ∈ s) (h𝒢 : 𝒢 ∈ V)
    (h1 : ∀ s ∈ B, ∃ b ∈ aleph1In V, ∀ G ∈ 𝒢, (∀ r ∈ G, r ∉ b) → ∃ r ∈ G, LeT T s r)
    (h2 : ∀ b ∈ aleph1In V, ∃ G ∈ 𝒢, {x | x ∈ G}.Finite ∧ ∀ r ∈ G, r ∉ b) : False := by
  classical
  have hBΩ : B ⊆ aleph1In V := fun _ h ↦ hT.A_sub (hBA h)
  have hF := fin_mem (V := V) aleph1In_mem
  have hBB := prod_mem hB hB
  have hL := definable_leT hT.T_mem
  let R1 (s b : ZFSet.{u}) := ∀ G ∈ 𝒢, (∀ r ∈ G, r ∉ b) → ∃ r ∈ G, LeT T s r
  let R2 (a z : ZFSet.{u}) := ∃ s ∈ B, ∃ t ∈ B, z = ZFSet.pair s t ∧ LeT T a s ∧ LeT T a t ∧
    ¬ LeT T s t ∧ ¬ LeT T t s
  let R3 (a b : ZFSet.{u}) := ∀ s ∈ B, LeT T a s → s ∈ b
  let R4 (F s : ZFSet.{u}) := ∀ x ∈ F, x ∈ s
  have m1 : ZFSet.pairSep R1 B (aleph1In V) ∈ V := pairSep_mem (by tvdef [hL]) hB aleph1In_mem
  have m2 : ZFSet.pairSep R2 B (ZFSet.prod B B) ∈ V := pairSep_mem (by tvdef [hL]) hB hBB
  have m3 : ZFSet.pairSep R3 B (aleph1In V) ∈ V := pairSep_mem (by tvdef [hL]) hB aleph1In_mem
  have m4 : ZFSet.pairSep R4 (fins V (aleph1In V)) B ∈ V := pairSep_mem (by tvdef) hF hB
  obtain ⟨θ, K, hK, hl⟩ := TreePoset.exists_model_list (V := V)
    [aleph1In V, B, ZFSet.prod B B, ZFSet.pairSep R1 B (aleph1In V),
      ZFSet.pairSep R2 B (ZFSet.prod B B), ZFSet.pairSep R3 B (aleph1In V),
      ZFSet.pairSep R4 (fins V (aleph1In V)) B] (by
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [aleph1In_mem, hB, hBB, m1, m2, m3, m4])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hΩ, hBK, hBBK, k1, k2, k3, k4⟩ := hl
  have hδ := hK.height_mem
  obtain ⟨G, hG, hGf, hGδ⟩ := h2 _ hδ
  have hcov (s) (hs : s ∈ B) (hsK : s ∈ K) : ∃ r ∈ G, LeT T s r := by
    obtain ⟨b, hbK, hb, h⟩ := hK.pick_rel hΩ k1 hsK hs (h1 s hs)
    exact h G hG fun r hr hrb ↦ hGδ r hr (mem_of_mem hδ hrb (ZFSet.mem_inter.mpr ⟨hbK, hb⟩))
  -- a largest antichain
  let P (S : Finset ZFSet.{u}) := (∀ s ∈ S, s ∈ B ∧ s ∈ K) ∧ ∀ s ∈ S, ∀ t ∈ S, LeT T s t → s = t
  obtain ⟨S, hS, hmax⟩ := exists_largest (P := P) (by simp [P]) hGf.toFinset.card fun S hS ↦ by
    have : ∀ s ∈ S, ∃ r ∈ G, LeT T s r := fun s hs ↦ hcov s (hS.1 s hs).1 (hS.1 s hs).2
    choose! f hf hfs using this
    refine Finset.card_le_card_of_injOn f (fun s hs ↦ by simpa using hf s hs) fun s hs t ht he ↦ ?_
    have h' := hfs t ht
    rw [← show f s = f t from he] at h'
    rcases LeT.linear hT (hfs s hs) h' with h | h
    exacts [hS.2 s hs t ht h, (hS.2 t ht s hs h).symm]
  have hgrow (S' : Finset ZFSet.{u}) (hS' : P S') : ¬ S.card < S'.card := (hmax S' hS').not_gt
  have hchain (a) (ha : a ∈ S) : ∀ s ∈ B, ∀ t ∈ B, LeT T a s → LeT T a t →
      LeT T s t ∨ LeT T t s := by
    by_contra! hno
    obtain ⟨s, hs, t, ht, has, hat, hst, hts⟩ := hno
    obtain ⟨haB, haK⟩ := hS.1 a ha
    obtain ⟨z, hzK, -, s, hs, t, ht, rfl, has, hat, hst, hts⟩ := hK.pick_rel hBBK k2 haK haB
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, s, hs, t, ht, rfl, has, hat, hst, hts⟩
    obtain ⟨hsK, htK⟩ := hK.unpair hzK
    have key {x y : ZFSet.{u}} (hx : x ∈ S.erase a) (hay : LeT T a y) :
        ¬ LeT T x y ∧ ¬ LeT T y x := by
      obtain ⟨hne, hx⟩ := Finset.mem_erase.mp hx
      constructor
      · intro h
        rcases LeT.linear hT h hay with h | h
        exacts [hne (hS.2 x hx a ha h), hne (hS.2 a ha x hx h).symm]
      · exact fun h ↦ hne (hS.2 a ha x hx (hay.trans hT h)).symm
    have ht' : t ∉ S.erase a := fun h ↦ (key h hat).1 (.inl rfl)
    have hs' : s ∉ insert t (S.erase a) := fun h ↦ by
      rcases Finset.mem_insert.mp h with rfl | h
      exacts [hst (.inl rfl), (key h has).1 (.inl rfl)]
    refine hgrow (insert s (insert t (S.erase a))) ⟨fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩ ?_
    · simp only [Finset.mem_insert] at hx
      rcases hx with rfl | rfl | hx
      exacts [⟨hs, hsK⟩, ⟨ht, htK⟩, hS.1 x (Finset.mem_of_mem_erase hx)]
    · simp only [Finset.mem_insert] at hx hy
      rcases hx with rfl | rfl | hx <;> rcases hy with rfl | rfl | hy
      · rfl
      · exact (hst hxy).elim
      · exact ((key hy has).2 hxy).elim
      · exact (hts hxy).elim
      · rfl
      · exact ((key hy hat).2 hxy).elim
      · exact ((key hx has).1 hxy).elim
      · exact ((key hx hat).1 hxy).elim
      · exact hS.2 x (Finset.mem_of_mem_erase hx) y (Finset.mem_of_mem_erase hy) hxy
    · rw [Finset.card_insert_of_notMem hs', Finset.card_insert_of_notMem ht',
        Finset.card_erase_of_mem ha]
      have := Finset.card_pos.mpr ⟨a, ha⟩
      omega
  have hbd (a) (ha : a ∈ S) : ∃ b ∈ K, b ∈ aleph1In V ∧ R3 a b := by
    refine hK.pick_rel hΩ k3 (hS.1 a ha).2 (hS.1 a ha).1 ?_
    have haV := TransitiveModel.trans hB (hS.1 a ha).1
    obtain ⟨b, hb, h⟩ := hT.thin (ZFSet.sep (LeT T a) B) (sep_mem₂ hL hB haV)
      (fun _ h ↦ hBA (ZFSet.mem_sep.mp h).1) fun r hr s hs ↦ by
        obtain ⟨hr, har⟩ := ZFSet.mem_sep.mp hr
        obtain ⟨hs, has⟩ := ZFSet.mem_sep.mp hs
        rcases hchain a ha r hr s hs har has with (h | h) | (h | h)
        exacts [.inl h, .inr (.inl h), .inl h.symm, .inr (.inr h)]
    exact ⟨b, hb, fun s hs has ↦ h s (ZFSet.mem_sep.mpr ⟨hs, has⟩)⟩
  choose! f hfK hf hfs using hbd
  -- a member of `B` above all these bounds
  obtain ⟨F, -, -, hFe⟩ := CohenSymmetry.realise_finite (M := V) (s := (S ∪ S.image f : Finset _))
    (Finset.finite_toSet _) (by
      intro x hx
      rcases Finset.mem_union.mp (Finset.mem_coe.mp hx) with h | h
      · exact TransitiveModel.trans hB (hS.1 x h).1
      · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp h
        exact TransitiveModel.trans aleph1In_mem (hf a ha))
  have hFm (x) : x ∈ F ↔ x ∈ S ∨ ∃ a ∈ S, f a = x := by
    rw [hFe, Finset.mem_coe, Finset.mem_union, Finset.mem_image]
  have hFf : {x | x ∈ F}.Finite :=
    (Finset.finite_toSet (S ∪ S.image f)).subset fun x hx ↦ (hFe x).mp hx
  have hFs : F ⊆ aleph1In V := fun x hx ↦ by
    rcases (hFm x).mp hx with h | ⟨a, ha, rfl⟩
    exacts [hBΩ (hS.1 x h).1, hf a ha]
  have hFK : F ∈ K := hK.finite_mem hΩ hFf fun x hx ↦ by
    rcases (hFm x).mp hx with h | ⟨a, ha, rfl⟩
    exacts [(hS.1 x h).2, hfK a ha]
  obtain ⟨s, hsK, hs, hsF⟩ := hK.pick_rel hBK k4 hFK ((mem_fin aleph1In_mem).mpr ⟨hFs, hFf⟩) (by
    obtain ⟨b, hb, h⟩ := exists_bound (V := V) hFf fun x hx ↦ hFs hx
    obtain ⟨s, hs, hbs⟩ := hu b hb
    exact ⟨s, hs, fun x hx ↦ mem_of_mem (hBΩ hs) (h x hx) hbs⟩)
  have hsS (a) (ha : a ∈ S) : ¬ LeT T a s ∧ ¬ LeT T s a := by
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · exact ZFSet.mem_asymm (hfs a ha s hs h) (hsF _ ((hFm _).mpr (.inr ⟨a, ha, rfl⟩)))
    · exact ZFSet.mem_irrefl a (h.subset hT (hsF _ ((hFm _).mpr (.inl ha))))
  have hsn : s ∉ S := fun h ↦ (hsS s h).1 (.inl rfl)
  refine hgrow (insert s S) ⟨fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩ ?_
  · rcases Finset.mem_insert.mp hx with rfl | hx
    exacts [⟨hs, hsK⟩, hS.1 x hx]
  · rcases Finset.mem_insert.mp hx with rfl | hx' <;> rcases Finset.mem_insert.mp hy with rfl | hy'
    · rfl
    · exact ((hsS y hy').2 hxy).elim
    · exact ((hsS x hx').1 hxy).elim
    · exact hS.2 x hx' y hy' hxy
  · rw [Finset.card_insert_of_notMem hsn]
    exact Nat.lt_succ_self _

/-- No finite set of nodes of `A` outside `d` kills all late demands in `Z`. -/
@[expose] def Lives (V : Set ZFSet.{u}) [TransitiveModel V] (T A Z d : ZFSet.{u}) : Prop :=
  ∀ G ∈ fins V A, (∀ r ∈ G, r ∉ d) → Often V fun b u ↦ ZFSet.pair b u ∈ Z ∧ ¬ Kills T G u

theorem Lives.mono (h : Lives V T A Z c) (hs : c ⊆ d) : Lives V T A Z d :=
  fun G hG hd ↦ h G hG fun r hr hc ↦ hd r hr (hs hc)

/-- The theorem for demands of bounded size. -/
private theorem exists_lives_of_card (hT : IsTree V T A) (k : ℕ) : ∀ {Z : ZFSet.{u}}, Z ∈ V →
    (∀ b u, ZFSet.pair b u ∈ Z → u ∈ Dem V → (fset u).card ≤ k) →
    Often V (fun b u ↦ ZFSet.pair b u ∈ Z) → ∃ d ∈ aleph1In V, Lives V T A Z d := by
  have hL := definable_leT hT.T_mem
  have hD := dem_mem (V := V)
  induction k with
  | zero =>
    refine fun {Z} _ hk ho ↦ ⟨_, omega_mem_aleph1In, fun G _ _ ↦ ho.mono fun b _ u hu h ↦ ⟨h, ?_⟩⟩
    rintro ⟨r, -, v, n, hn, -⟩
    have h0 := Finset.card_eq_zero.mp (Nat.le_zero.mp (hk b u h hu))
    exact Finset.notMem_empty _ (h0 ▸ (mem_fset (mem_dem.mp hu).2).mpr hn)
  | succ k ih =>
    intro Z hZ hk ho
    by_contra! hno
    have hFA := fin_mem hT.A_mem
    have hKl := definable_kills hT.T_mem
    let 𝒢 := ZFSet.sep (fun G ↦ ¬ Often V fun b u ↦ ZFSet.pair b u ∈ Z ∧ ¬ Kills T G u) (fins V A)
    have h𝒢 : 𝒢 ∈ V := sep_mem_of_definable (by unfold Often; tvdef [hKl]) hFA
    have h𝒢m {G : ZFSet.{u}} (hG : G ∈ 𝒢) : G ∈ fins V A ∧ ∃ b ∈ aleph1In V, ∀ b' ∈ aleph1In V,
        b ∈ b' → ∀ u ∈ Dem V, ZFSet.pair b' u ∈ Z → Kills T G u := by
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hG
      refine ⟨h1, ?_⟩
      unfold Often at h2
      push Not at h2
      exact h2
    have hout (b) (hb : b ∈ aleph1In V) : ∃ G ∈ 𝒢, ∀ r ∈ G, r ∉ b := by
      have := hno b hb
      unfold Lives at this
      push Not at this
      obtain ⟨G, hG, hr, h⟩ := this
      exact ⟨G, ZFSet.mem_sep.mpr ⟨hG, h⟩, hr⟩
    let B := ZFSet.sep (fun s ↦ ∃ b ∈ aleph1In V, ∀ G ∈ 𝒢, (∀ r ∈ G, r ∉ b) →
      ∃ r ∈ G, LeT T s r) A
    have hB : B ∈ V := sep_mem_of_definable (by tvdef [hL]) hT.A_mem
    refine no_cover hT hB ZFSet.sep_subset (fun b hb ↦ ?_) h𝒢 (fun s hs ↦ (ZFSet.mem_sep.mp hs).2)
      fun b hb ↦ ?_
    swap
    · obtain ⟨G, hG, h⟩ := hout b hb
      exact ⟨G, hG, ((mem_fin hT.A_mem).mp (h𝒢m hG).1).2, h⟩
    -- `B` is unbounded
    obtain ⟨e, he, hbe, -⟩ := exists_above hb hb
    obtain ⟨G, hG, hGe⟩ := hout e he
    obtain ⟨hGA, b₀, hb₀, hkill⟩ := h𝒢m hG
    obtain ⟨hGA, hGf⟩ := (mem_fin hT.A_mem).mp hGA
    let Up (r u : ZFSet.{u}) := ∃ v n, ZFSet.pair v n ∈ u ∧ LeT T r v
    have hoG : Often V fun b u ↦ ∃ r ∈ {x | x ∈ G}, ZFSet.pair b u ∈ Z ∧ Up r u := fun b hb ↦ by
      obtain ⟨b₁, hb₁, h1, h2⟩ := exists_above hb hb₀
      obtain ⟨b', hb', hbb, u, hu, hz⟩ := ho b₁ hb₁
      obtain ⟨r, hr, h⟩ := hkill b' hb' (mem_of_mem hb' h2 hbb) u hu hz
      exact ⟨b', hb', mem_of_mem hb' h1 hbb, u, hu, r, hr, hz, h⟩
    obtain ⟨r, hr, hor⟩ := hoG.pigeonhole hGf
    have hrA := hGA hr
    have hrΩ := hT.A_sub hrA
    have hrV := TransitiveModel.trans aleph1In_mem hrΩ
    have her : e ⊆ r := (subset_or_mem he hrΩ).resolve_right (hGe r hr)
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hrA, ?_⟩, her hbe⟩
    let Cut (b u' : ZFSet.{u}) := ∃ u ∈ Dem V, ZFSet.pair b u ∈ Z ∧ ∃ v ∈ aleph1In V,
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u ∧ LeT T r v ∧ u' ⊆ u ∧
        (∀ m ∈ ZFSet.omega.{u}, ¬ ZFSet.pair v m ∈ u') ∧ ∀ w ∈ aleph1In V, ∀ m ∈ ZFSet.omega.{u},
          ZFSet.pair w m ∈ u → w = v ∨ ZFSet.pair w m ∈ u'
    have hZ' : ZFSet.pairSep Cut (aleph1In V) (Dem V) ∈ V :=
      pairSep_mem (by tvdef [hL]) aleph1In_mem hD
    obtain ⟨d, hd, hlive⟩ := ih hZ' (fun b u' hz hu' ↦ by
      obtain ⟨-, -, u, hu, hz, v, hv, n, hn, hvn, -, hs, hv', -⟩ := TreePoset.pair_mem_sep.mp hz
      have h1 := (mem_dem.mp hu).2
      have h2 := (mem_dem.mp hu').2
      refine Nat.le_of_lt_succ (lt_of_lt_of_le (Finset.card_lt_card
        ⟨fun x hx ↦ (mem_fset h1).mpr (hs ((mem_fset h2).mp hx)), fun h ↦ hv' n hn
          ((mem_fset h2).mp (h ((mem_fset h1).mpr hvn)))⟩) (hk b u hz hu))) (hor.imp_cut
        (Q := fun b u' ↦ ZFSet.pair b u' ∈ ZFSet.pairSep Cut (aleph1In V) (Dem V)) (by
      rintro b hb u hu ⟨hz, v, n, hvn, hrv⟩
      obtain ⟨hv, hn⟩ := pair_mem_dem hu hvn
      obtain ⟨hus, huf⟩ := mem_dem.mp hu
      let u' := ZFSet.sep (fun x ↦ ∀ m, x ≠ ZFSet.pair v m) u
      have hs : u' ⊆ u := ZFSet.sep_subset
      have hu' : u' ∈ Dem V := mem_dem.mpr ⟨fun x hx ↦ hus (hs hx), huf.subset fun x hx ↦ hs hx⟩
      refine ⟨u', hu', TreePoset.pair_mem_sep.mpr ⟨hb, hu', u, hu, hz, v, hv, n, hn, hvn, hrv, hs,
        fun m _ h ↦ (ZFSet.mem_sep.mp h).2 m rfl, fun w _ m _ h ↦ ?_⟩⟩
      by_cases hwv : w = v
      · exact .inl hwv
      · exact .inr (ZFSet.mem_sep.mpr ⟨h, fun m' h' ↦ hwv (ZFSet.pair_inj.mp h').1⟩)))
    obtain ⟨d', hd', hdd, hrd⟩ := exists_above hd hrΩ
    refine ⟨d', hd', fun G' hG' hG'd ↦ ?_⟩
    obtain ⟨hG'A, b₁, hb₁, hkill'⟩ := h𝒢m hG'
    obtain ⟨b', hb', hbb, u', hu', hz, hnk⟩ := hlive G' hG'A
      (fun r hr h ↦ hG'd r hr (mem_of_mem hd' h hdd)) b₁ hb₁
    obtain ⟨-, -, u, hu, hz, v, hv, n, hn, hvn, hrv, -, -, hrest⟩ := TreePoset.pair_mem_sep.mp hz
    obtain ⟨s, hs, w, m, hwm, hsw⟩ := hkill' b' hb' hbb u hu hz
    obtain ⟨hw, hm⟩ := pair_mem_dem hu hwm
    rcases hrest w hw m hm hwm with rfl | h
    · exact ⟨s, hs, LeT.of_mem hT (LeT.linear hT hrv hsw) hd' hrd (hG'd s hs)⟩
    · exact (hnk ⟨s, hs, w, m, h, hsw⟩).elim

/-- **Large sets of demands are not killed.** If `Z` contains demands with arbitrarily large index,
then for some countable ordinal `d` no finite set of nodes of `A` outside `d` kills all late demands
in `Z`. -/
theorem exists_lives (hT : IsTree V T A) (hZ : Z ∈ V)
    (h : Often V fun b u ↦ ZFSet.pair b u ∈ Z) : ∃ d ∈ aleph1In V, Lives V T A Z d := by
  have hD := dem_mem (V := V)
  have hI := PartitionForcing.definable_hasInjectionIn (V := V)
  let R (n b : ZFSet.{u}) := ∃ u ∈ Dem V, ZFSet.pair b u ∈ Z ∧ ¬ HasInjectionIn V n u
  have hR : Definable2 V R := by tvdef [hI]
  let E := ZFSet.sep (fun b ↦ ∃ u ∈ Dem V, ZFSet.pair b u ∈ Z) (aleph1In V)
  have hE : E ∈ V := sep_mem_of_definable (by tvdef) aleph1In_mem
  have hEs : E ⊆ aleph1In V := ZFSet.sep_subset
  have hcard {u : ZFSet.{u}} (hu : u ∈ Dem V) (n : ℕ) :
      HasInjectionIn V (zfNat.{u} n) u ↔ n ≤ (fset u).card :=
    hasInjectionIn_zfNat_iff (TransitiveModel.trans hD hu) (mem_dem.mp hu).2 n
  obtain ⟨n, hn, hun⟩ : ∃ n ∈ ZFSet.omega.{u}, ¬ IsCountableIn V (ZFSet.sep (R n) E) := by
    by_contra! hno
    have hEc := isCountableIn_of_cover omega_mem hE isCountableIn_omega hR hno fun b hb ↦ by
      obtain ⟨u, hu, hz⟩ := (ZFSet.mem_sep.mp hb).2
      exact ⟨_, zfNat_mem_omega ((fset u).card + 1), u, hu, hz,
        fun h ↦ Nat.not_succ_le_self _ ((hcard hu _).mp h)⟩
    obtain ⟨b, hb, h'⟩ := exists_bound_of_isCountableIn_aleph1 hE hEs hEc
    obtain ⟨b', hb', hbb, u, hu, hz⟩ := h b hb
    exact ZFSet.mem_asymm hbb (h' b' (ZFSet.mem_sep.mpr ⟨hb', u, hu, hz⟩))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hnV : zfNat n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega.{u} n)
  let Q (b u : ZFSet.{u}) := ZFSet.pair b u ∈ Z ∧ ¬ HasInjectionIn V (zfNat n) u
  have hZ' : ZFSet.pairSep Q (aleph1In V) (Dem V) ∈ V :=
    pairSep_mem (by tvdef [hI]) aleph1In_mem hD
  obtain ⟨d, hd, hl⟩ := exists_lives_of_card hT n hZ' (fun b u hz hu ↦ by
    have h1 := (hcard hu n).not.mp (TreePoset.pair_mem_sep.mp hz).2.2.2
    exact (not_le.mp h1).le) fun b hb ↦ by
      obtain ⟨b', hb', hbb⟩ := unbounded_of_uncountable_aleph1 (M := V)
        (sep_mem₂ hR hE hnV) (fun _ h ↦ hEs (ZFSet.mem_sep.mp h).1) hun b hb
      obtain ⟨hbE, u, hu, hz⟩ := ZFSet.mem_sep.mp hb'
      exact ⟨b', hEs hbE, hbb, u, hu, TreePoset.pair_mem_sep.mpr ⟨hEs hbE, hu, hz⟩⟩
  exact ⟨d, hd, fun G hG hGd ↦ (hl G hG hGd).mono fun b _ u _ h ↦
    ⟨(TreePoset.pair_mem_sep.mp h.1).2.2.1, h.2⟩⟩

end TopologyByExample.Forcing.SealingTree
