/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SealingTrees.Fusion
public import TopologyByExample.Wip.SealingTrees.Meet
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# The sealing poset is totally proper

Let `K` be a countable elementary submodel. We prove the fusion theorem for the sealing poset: given
countably many properties of pairs of a condition in `K` and a finite set of colours, there is a
condition `q` below a decreasing sequence of such pairs which decides them: for each of the
properties some pair in the sequence has the property, or no smaller pair has it.

* `Rich.exists_fusion`: the fusion theorem;
* `Bounded`: the assumption that the relations bounding first predecessors exist;
* `Rich.exists_lower_bound`: below each condition in `K` there is a condition which is below a
  member in `K` of each dense set in `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.SealingTree

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {T A C D E E' F G I K W Z a b c d e h i p q r r' s t u v m n x y z θ δ : ZFSet.{u}}

/-- The pairs of a condition in `K` and a finite set of colours. -/
noncomputable def pairs (V : Set ZFSet.{u}) [TransitiveModel V] (T A K : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ IsCond V T A (fstOf x)) (ZFSet.prod K (fins V ZFSet.omega))

theorem pair_mem_pairs : ZFSet.pair r E ∈ pairs V T A K ↔
    IsCond V T A r ∧ r ∈ K ∧ E ∈ fins V ZFSet.omega := by
  rw [pairs, ZFSet.mem_sep, ZFSet.pair_mem_prod, fstOf_pair, and_comm]

theorem mem_pairs : x ∈ pairs V T A K ↔ ∃ r E, x = ZFSet.pair r E ∧ IsCond V T A r ∧ r ∈ K ∧
    E ∈ fins V ZFSet.omega := by
  constructor
  · intro h
    obtain ⟨r, hr, E, hE, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp h).1
    exact ⟨r, E, rfl, pair_mem_pairs.mp h⟩
  · rintro ⟨r, E, rfl, h⟩
    exact pair_mem_pairs.mpr h

/-- The height of an elementary submodel has no largest element. -/
theorem Rich.exists_gt (hK : Rich V T A θ K) (hs : s ∈ Model.height V K) :
    ∃ a ∈ Model.height V K, s ∈ a := by
  obtain ⟨hsK, hsΩ⟩ := ZFSet.mem_inter.mp hs
  obtain ⟨b, hb, hsb, -⟩ := exists_above hsΩ hsΩ
  obtain ⟨a, haK, ha, hsa⟩ := hK.model.witness hK.aleph1 (P := fun x ↦ s ∈ x) (.mem 1 0) [s]
    (by simpa using hsK) (fun _ _ ↦ Iff.rfl) ⟨b, hb, hsb⟩
  exact ⟨a, ZFSet.mem_inter.mpr ⟨haK, ha⟩, hsa⟩

/-- The families of properties which make the union of a sequence of pairs a condition, followed by
given families. -/
def Goal (V : Set ZFSet.{u}) [TransitiveModel V] (T A δ h e : ZFSet.{u})
    (S : ℕ → ZFSet.{u} → ZFSet.{u} → Prop) : ℕ → ZFSet.{u} → ZFSet.{u} → Prop
  | 0 => fun i x ↦ ∃ W ∈ V, Part V T A δ h e (fstOf i) (sndOf i) (fstOf x) (sndOf x) W
  | 1 => fun i x ↦ fstOf i ⊆ hgt (fstOf x) ∧ ∀ t ∈ aleph1In V,
      (∀ a' ∈ δ, fstOf i ⊆ a' → ∃ s ∈ δ, ZFSet.pair a' s ∈ h ∧ s ∉ a' ∧ LeT T s t) →
        ∃ n ∈ sndOf x, sndOf i ∈ n ∧ Fre T (col (fstOf x)) t n
  | j + 2 => S j

theorem definable_goal (hT : T ∈ V) (hA : A ∈ V) (hδ : δ ∈ V) (hh : h ∈ V) (he : e ∈ V)
    {S : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} (hS : ∀ j, Definable2 V (S j)) :
    ∀ j, Definable2 V (Goal V T A δ h e S j)
  | 0 => by
    have hD := dem_mem (V := V)
    have hF := fin_mem hA
    have hl : Definable1 V fun W ↦ Lives V T A W e := by
      unfold Lives Often
      tvdef [definable_kills hT]
    have h' : Definable2 V fun i x ↦ ∃ W ∈ V, (∀ b ∈ aleph1In V, ∀ u ∈ Dem V,
        ZFSet.pair b u ∈ W → ZFSet.pair b u ∈ fstOf i ∧ Avoid T (col (fstOf x)) u ∧
          ¬ Kills T (sndOf i) u) ∧ (∀ b ∈ aleph1In V, ∀ u ∈ Dem V, ZFSet.pair b u ∈ W →
            ∀ v ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair v n ∈ u → n ∈ sndOf x ∧
              Fits T δ h v (hgt (fstOf x))) ∧ Lives V T A W e := by
      tvdef [defTerm_fstOf, defTerm_sndOf, defTerm_col, defTerm_hgt, definable_kills hT,
        definable_avoid hT, definable_fits hT hδ hh, hl]
    exact h'.of_iff fun ρ _ ↦ exists_congr fun W ↦ and_congr_right fun _ ↦
      ⟨fun h ↦ ⟨h.1, h.2.1, h.2.2⟩, fun h ↦ ⟨h.spec, h.fits, h.lives⟩⟩
  | 1 => by
    have h' : Definable2 V fun i x ↦ fstOf i ⊆ hgt (fstOf x) ∧ ∀ t ∈ aleph1In V,
      (∀ a' ∈ δ, fstOf i ⊆ a' → ∃ s ∈ δ, ZFSet.pair a' s ∈ h ∧ s ∉ a' ∧ LeT T s t) →
        ∃ n ∈ sndOf x, sndOf i ∈ n ∧ Fre T (col (fstOf x)) t n := by
      tvdef [defTerm_fstOf, defTerm_sndOf, defTerm_col, defTerm_hgt, definable_leT hT,
        definable_fre hT]
    exact h'
  | j + 2 => hS j

/-- The union of a chain of colourings of unbounded height is a colouring. -/
theorem Rich.colouring_union (hK : Rich V T A θ K)
    (hh : IsBound V T (Model.height V K) h) (hCP : C ⊆ pairs V T A K)
    (hch : ∀ x ∈ C, ∀ y ∈ C, FusLe V T (Model.height V K) h x y ∨
      FusLe V T (Model.height V K) h y x)
    (hgoal : ∀ a ∈ Model.height V K, ∀ m ∈ ZFSet.omega.{u}, ∃ r E, ZFSet.pair r E ∈ C ∧
      a ⊆ hgt r ∧ ∀ t ∈ aleph1In V, (∀ a' ∈ Model.height V K, a ⊆ a' →
        ∃ s ∈ Model.height V K, ZFSet.pair a' s ∈ h ∧ s ∉ a' ∧ LeT T s t) →
          ∃ n ∈ E, m ∈ n ∧ Fre T (col r) t n)
    (hc : ∀ z, z ∈ c ↔ ∃ r E, ZFSet.pair r E ∈ C ∧ z ∈ col r) :
    Colouring V T A c (Model.height V K) := by
  have hδ := hK.model.height_mem
  have hcond {r E : ZFSet.{u}} (h : ZFSet.pair r E ∈ C) := pair_mem_pairs.mp (hCP h)
  -- two elements of the union belong to one colouring
  have hcom {r E r' E' : ZFSet.{u}} (h1 : ZFSet.pair r E ∈ C) (h2 : ZFSet.pair r' E' ∈ C) :
      ∃ r₁ E₁, ZFSet.pair r₁ E₁ ∈ C ∧
        FusLe V T (Model.height V K) h (ZFSet.pair r₁ E₁) (ZFSet.pair r E) ∧
        FusLe V T (Model.height V K) h (ZFSet.pair r₁ E₁) (ZFSet.pair r' E') := by
    rcases hch _ h1 _ h2 with h | h
    exacts [⟨r, E, h1, .refl, h⟩, ⟨r', E', h2, h, .refl⟩]
  have hdom {r E s n : ZFSet.{u}} (h1 : ZFSet.pair r E ∈ C) (hs : ZFSet.pair s n ∈ col r) :
      s ∈ Model.height V K := by
    obtain ⟨s', -, n', -, he, hsr⟩ := (hcond h1).1.colouring.pairs _ hs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact mem_of_mem hδ hsr (hK.hgt_mem (hcond h1).1 (hcond h1).2.1)
  refine ⟨fun z hz ↦ ?_, fun s hsA hs ↦ ?_, fun s hs m hm n hn h1 h2 ↦ ?_,
    fun s hs n hn h1 r hrs h2 ↦ ?_, fun t ht m hm ↦ ?_⟩
  · obtain ⟨r, E, hr, hz⟩ := (hc z).mp hz
    obtain ⟨s, hs, n, hn, rfl, -⟩ := (hcond hr).1.colouring.pairs z hz
    exact ⟨s, hs, n, hn, rfl, hdom hr hz⟩
  · obtain ⟨a, ha, hsa⟩ := hK.exists_gt hs
    obtain ⟨r, E, hr, har, -⟩ := hgoal a ha ∅ ZFSet.omega_zero
    obtain ⟨n, hn, h'⟩ := (hcond hr).1.colouring.total s hsA (har hsa)
    exact ⟨n, hn, (hc _).mpr ⟨r, E, hr, h'⟩⟩
  · obtain ⟨r, E, hr, h1⟩ := (hc _).mp h1
    obtain ⟨r', E', hr', h2⟩ := (hc _).mp h2
    obtain ⟨r₁, E₁, h3, h4, h5⟩ := hcom hr hr'
    exact (hcond h3).1.colouring.unique s hs m hm n hn ((fusLe_pair.mp h4).1.1 h1)
      ((fusLe_pair.mp h5).1.1 h2)
  · obtain ⟨p, E, hp, h1⟩ := (hc _).mp h1
    obtain ⟨p', E', hp', h2⟩ := (hc _).mp h2
    obtain ⟨r₁, E₁, h3, h4, h5⟩ := hcom hp hp'
    exact (hcond h3).1.colouring.inj s hs n hn ((fusLe_pair.mp h4).1.1 h1) r hrs
      ((fusLe_pair.mp h5).1.1 h2)
  · obtain ⟨a, ha, hfit⟩ := hh.fits t ht
    obtain ⟨r, E, hr, har, hcol⟩ := hgoal a ha m hm
    rcases hfit with hfit | hfit
    · obtain ⟨n, hn, hmn, hf⟩ := (hcond hr).1.colouring.free t ht m hm
      refine ⟨n, hn, hmn, fun s hst hs ↦ ?_⟩
      obtain ⟨r', E', hr', h2⟩ := (hc _).mp hs
      obtain ⟨r₁, E₁, h3, h4, h5⟩ := hcom hr hr'
      exact hf s hst ((hcond hr).1.col_of_str (hcond h3).1 (fusLe_pair.mp h4).1
        (har (hfit s (.inr hst) (hdom hr' h2))) ((fusLe_pair.mp h5).1.1 h2))
    · obtain ⟨n, hnE, hmn, hf⟩ := hcol t ht fun a' ha' haa ↦ by
        obtain ⟨s, h1, h2⟩ := hfit a' ha' haa
        exact ⟨s, hh.sub h1, h1, h2⟩
      refine ⟨n, ((mem_fin omega_mem).mp (hcond hr).2.2).1 hnE, hmn, fun s hst hs ↦ ?_⟩
      obtain ⟨r', E', hr', h2⟩ := (hc _).mp hs
      obtain ⟨r₁, E₁, h3, h4, h5⟩ := hcom hr hr'
      exact (fusLe_pair.mp h4).2.2 t ht (.inr fun a' ha' haa ↦ hfit a' ha'
        fun _ h ↦ haa (har h)) n hnE hf s hst ((fusLe_pair.mp h5).1.1 h2)

/-- **The fusion theorem.** -/
theorem Rich.exists_fusion (hK : Rich V T A θ K) (hT : IsTree V T A)
    (hh : IsBound V T (Model.height V K) h) (hpK : p ∈ K) (hp : IsCond V T A p)
    (hE : E ∈ fins V ZFSet.omega) (hI : I ∈ V) (hIc : IsCountableIn V I)
    {S : ℕ → ZFSet.{u} → ZFSet.{u} → Prop} (N : ℕ) (hS : ∀ j, Definable2 V (S j)) :
    ∃ q, IsCond V T A q ∧ Str q p ∧ ∀ j < N, ∀ i ∈ I, ∃ r E', ZFSet.pair r E' ∈ pairs V T A K ∧
      Str q r ∧ Str r p ∧ (S j i (ZFSet.pair r E') ∨ ∀ r' E'', ZFSet.pair r' E'' ∈ pairs V T A K →
        FusLe V T (Model.height V K) h (ZFSet.pair r' E'') (ZFSet.pair r E') →
          ¬ S j i (ZFSet.pair r' E'')) := by
  have hδ := hK.model.height_mem
  have hδV := TransitiveModel.trans aleph1In_mem hδ
  have hKV : K ∈ V := hK.model.elem.1
  have hKc : IsCountableIn V K := hK.model.elem.2.1
  have hω := omega_mem (M := V)
  have hFω := fin_mem hω
  obtain ⟨e, he, hδe, hpart⟩ := hK.exists_large_part hT hh
  have heV := TransitiveModel.trans aleph1In_mem he
  have hAe := sep_mem_of_definable (P := fun s ↦ s ∈ e) (by zfdef) hT.A_mem
  have hAc : IsCountableIn V (ZFSet.sep (fun s ↦ s ∈ e) A) := isCountableIn_of_subset hAe heV
    (fun s hs ↦ (ZFSet.mem_sep.mp hs).2) (isCountableIn_of_mem_aleph1In he)
  have hG := fin_mem hAe
  have hGc := b3_hasInjectionIn_finSubsetsIn hAe hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hAc
  have hX₁ := prod_mem hKV hG
  have hX₂ := prod_mem hKV hω
  have hP : pairs V T A K ∈ V := sep_mem_of_definable (by
    tvdef [defTerm_fstOf, definable_isCond hT.T_mem hT.A_mem]) (prod_mem hKV hFω)
  obtain ⟨C, hC, hCP, hCc, hpC, hCp, hch, hgoal⟩ := exists_deciding_chain hP
    (definable_fusLe hT.T_mem hδV hh.mem) (fun _ _ ↦ .refl) (fun _ _ _ _ _ _ ↦ .trans)
    (union_mem hI (union_mem hX₁ hX₂))
    (isCountableIn_union hI (union_mem hX₁ hX₂) hIc (isCountableIn_union hX₁ hX₂
      (isCountableIn_prod hKV hG hKc hGc) (isCountableIn_prod hKV hω hKc isCountableIn_omega)))
    (N + 2) (definable_goal hT.T_mem hT.A_mem hδV hh.mem heV hS)
    (pair_mem_pairs.mpr ⟨hp, hpK, hE⟩)
  have hcond {r E : ZFSet.{u}} (h : ZFSet.pair r E ∈ C) := pair_mem_pairs.mp (hCP h)
  have hcV : ZFSet.sep (fun z ↦ ∃ x ∈ C, z ∈ col (fstOf x)) (ZFSet.prod A ZFSet.omega) ∈ V :=
    sep_mem_of_definable (by tvdef [defTerm_fstOf, defTerm_col]) (prod_mem hT.A_mem hω)
  have hc (z) : z ∈ ZFSet.sep (fun z ↦ ∃ x ∈ C, z ∈ col (fstOf x)) (ZFSet.prod A ZFSet.omega) ↔
      ∃ r E, ZFSet.pair r E ∈ C ∧ z ∈ col r := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, hz⟩
      obtain ⟨r, E, rfl, -⟩ := mem_pairs.mp (hCP hx)
      exact ⟨r, E, hx, by rwa [fstOf_pair] at hz⟩
    · rintro ⟨r, E, hx, hz⟩
      obtain ⟨s, hs, n, hn, rfl, -⟩ := (hcond hx).1.colouring.pairs z hz
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hn⟩, _, hx, fstOf_pair.symm ▸ hz⟩
  have hΨV : ZFSet.sep (fun Z ↦ ∃ x ∈ C, Z ∈ pro (fstOf x)) K ∈ V :=
    sep_mem_of_definable (by tvdef [defTerm_fstOf, defTerm_pro]) hKV
  have hΨ (Z) : Z ∈ ZFSet.sep (fun Z ↦ ∃ x ∈ C, Z ∈ pro (fstOf x)) K ↔
      ∃ r E, ZFSet.pair r E ∈ C ∧ Z ∈ pro r := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, hz⟩
      obtain ⟨r, E, rfl, -⟩ := mem_pairs.mp (hCP hx)
      exact ⟨r, E, hx, by rwa [fstOf_pair] at hz⟩
    · rintro ⟨r, E, hx, hz⟩
      exact ⟨hK.pro_sub (hcond hx).1 (hcond hx).2.1 hz, _, hx, fstOf_pair.symm ▸ hz⟩
  have hcol := hK.colouring_union hh hCP hch (fun a ha m hm ↦ by
    have hi : ZFSet.pair a m ∈ I ∪ (ZFSet.prod K (fins V (ZFSet.sep (fun s ↦ s ∈ e) A)) ∪
        ZFSet.prod K ZFSet.omega) := ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr
          (ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_inter.mp ha).1, hm⟩))))
    obtain ⟨x, hx, h1⟩ := hgoal 1 (by omega) _ hi
    obtain ⟨r, E, rfl, hr⟩ := mem_pairs.mp (hCP hx)
    refine ⟨r, E, hx, ?_⟩
    rcases h1 with h1 | h1
    · simpa only [Goal, fstOf_pair, sndOf_pair] using h1
    · obtain ⟨r', hr'K, hr', E', hE', hle, h2, h3⟩ :=
        hK.exists_colours hT hh hr.2.1 hr.1 hr.2.2 ha hm
      refine (h1 _ (pair_mem_pairs.mpr ⟨hr', hr'K, hE'⟩) hle ?_).elim
      simp only [Goal, fstOf_pair, sndOf_pair]
      refine ⟨h2, fun t ht h4 ↦ h3 t ht fun a' ha' haa ↦ ?_⟩
      obtain ⟨s, -, h5⟩ := h4 a' ha' haa
      exact ⟨s, h5⟩) hc
  obtain ⟨c, hcV', hcc, hsub, hkeep, -⟩ := exists_colouring hT hcV hcol hδ he hδe hΨV
    (isCountableIn_of_subset hΨV hKV ZFSet.sep_subset hKc) (empty_mem_fins hω)
    fun Z hZ G hG hGe ↦ by
      obtain ⟨r₀, E₀, h0, hZ0⟩ := (hΨ Z).mp hZ
      have hG' : G ∈ fins V (ZFSet.sep (fun s ↦ s ∈ e) A) := (mem_fin hAe).mpr
        ⟨fun s hs ↦ ZFSet.mem_sep.mpr ⟨((mem_fin hT.A_mem).mp hG).1 hs, (hGe s hs).2⟩,
          ((mem_fin hT.A_mem).mp hG).2⟩
      have hi : ZFSet.pair Z G ∈ I ∪ (ZFSet.prod K (fins V (ZFSet.sep (fun s ↦ s ∈ e) A)) ∪
        ZFSet.prod K ZFSet.omega) := ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl
          (ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hZ).1, hG'⟩))))
      obtain ⟨x, hx, h1⟩ := hgoal 0 (by omega) _ hi
      obtain ⟨r, E, rfl, hr⟩ := mem_pairs.mp (hCP hx)
      have h1 : ∃ W ∈ V, Part V T A (Model.height V K) h e Z G r E W := by
        rcases h1 with h1 | h1
        · simpa only [Goal, fstOf_pair, sndOf_pair] using h1
        · obtain ⟨r₁, E₁, h2, h3, h4⟩ : ∃ r₁ E₁, ZFSet.pair r₁ E₁ ∈ C ∧
              FusLe V T (Model.height V K) h (ZFSet.pair r₁ E₁) (ZFSet.pair r E) ∧
              FusLe V T (Model.height V K) h (ZFSet.pair r₁ E₁) (ZFSet.pair r₀ E₀) := by
            rcases hch _ hx _ h0 with h | h
            exacts [⟨r, E, hx, .refl, h⟩, ⟨r₀, E₀, h0, h, .refl⟩]
          obtain ⟨r', hr'K, hr', E', hE', hle, h5⟩ := hpart r₁ (hcond h2).2.1 (hcond h2).1 E₁
            (hcond h2).2.2 Z ((fusLe_pair.mp h4).1.2.2 hZ0) G hG hGe
          refine (h1 _ (pair_mem_pairs.mpr ⟨hr', hr'K, hE'⟩) (hle.trans h3) ?_).elim
          simpa only [Goal, fstOf_pair, sndOf_pair] using h5
      obtain ⟨W, hW, hWp⟩ := h1
      refine ⟨W, hW, E, hr.2.2, fun b hb u hu hbu ↦ ⟨(hWp.spec b hb u hu hbu).1, ?_,
        (hWp.spec b hb u hu hbu).2.2, fun v hv n hn h ↦ (hWp.fits b hb u hu hbu v hv n hn h).1⟩,
          hWp.lives⟩
      intro s v n hn hs hsc
      obtain ⟨r', E', hr', h2⟩ := (hc _).mp hsc
      rcases hch _ hx _ hr' with h3 | h3
      · exact (hWp.spec b hb u hu hbu).2.1 s v n hn hs ((fusLe_pair.mp h3).1.1 h2)
      · exact hWp.avoid h3 hb hu hbu s v n hn hs h2
  have hΨs (Z) (hZ : Z ∈ ZFSet.sep (fun Z ↦ ∃ x ∈ C, Z ∈ pro (fstOf x)) K) :
      Z ⊆ ZFSet.prod (aleph1In V) (Dem V) := by
    obtain ⟨r, E, hr, hZ⟩ := (hΨ Z).mp hZ
    exact (hcond hr).1.sub Z hZ
  have hbelow {r E : ZFSet.{u}} (h : ZFSet.pair r E ∈ C) : Str (ZFSet.pair c (ZFSet.pair e
      (ZFSet.sep (fun Z ↦ ∃ x ∈ C, Z ∈ pro (fstOf x)) K))) r := by
    simp only [Str, col_mk, hgt_mk, pro_mk]
    exact ⟨fun z hz ↦ hsub ((hc z).mpr ⟨r, E, h, hz⟩), fun s hs ↦ hδe (mem_of_mem hδ hs
      (hK.hgt_mem (hcond h).1 (hcond h).2.1)), fun Z hZ ↦ (hΨ Z).mpr ⟨r, E, h, hZ⟩⟩
  refine ⟨_, isCond_mk.mpr ⟨hcV', hcc, he, hΨV, isCountableIn_of_subset hΨV hKV ZFSet.sep_subset
    hKc, hΨs, hkeep⟩, hbelow hpC, fun j hj i hi ↦ ?_⟩
  obtain ⟨x, hx, h1⟩ := hgoal (j + 2) (by omega) i (ZFSet.mem_union.mpr (.inl hi))
  obtain ⟨r, E, rfl, hr⟩ := mem_pairs.mp (hCP hx)
  exact ⟨r, E, hCP hx, hbelow hx, (fusLe_pair.mp (hCp _ hx)).1, h1.imp id
    fun h r' E' hr' hle ↦ h _ hr' hle⟩

/-- For each nonzero countable ordinal `δ` some relation bounds the first predecessors in `δ`. -/
def Bounded (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In V, (∃ s, s ∈ δ) → ∃ h, IsBound V T δ h

/-- The height of an elementary submodel is not empty. -/
theorem Rich.exists_bound (hK : Rich V T A θ K) (hb : Bounded V T) :
    ∃ h, IsBound V T (Model.height V K) h :=
  hb _ hK.model.height_mem ⟨_, ZFSet.mem_inter.mpr
    ⟨hK.model.omega_mem hK.aleph1, omega_mem_aleph1In⟩⟩

/-- **Total properness.** Below each condition in the submodel there is a condition which is below a
member in the submodel of each dense set in the submodel. -/
theorem Rich.exists_lower_bound (hK : Rich V T A θ K) (hT : IsTree V T A) (hb : Bounded V T)
    (hpK : p ∈ K) (hp : IsCond V T A p) : ∃ q, IsCond V T A q ∧ Str q p ∧
      ∀ D ∈ K, (∀ q ∈ D, IsCond V T A q) → (∀ r, IsCond V T A r → ∃ q ∈ D, Str q r) →
        ∃ d ∈ D, d ∈ K ∧ Str q d := by
  obtain ⟨h, hh⟩ := hK.exists_bound hb
  obtain ⟨q, hq, hqp, hS⟩ := hK.exists_fusion hT hh hpK hp (empty_mem_fins omega_mem)
    hK.model.elem.1 hK.model.elem.2.1 (S := fun _ D x ↦ fstOf x ∈ D) 1 fun _ ↦
      .mem' (defTerm_fstOf (.var 1)) (.var 0)
  refine ⟨q, hq, hqp, fun D hDK hD hden ↦ ?_⟩
  obtain ⟨r, E, hr, hqr, -, h1⟩ := hS 0 (by omega) D hDK
  obtain ⟨hr, hrK, hE⟩ := pair_mem_pairs.mp hr
  rcases h1 with h1 | h1
  · rw [fstOf_pair] at h1
    exact ⟨r, h1, hrK, hqr⟩
  · obtain ⟨r', hr'K, hr'D, hrr, hf⟩ := hK.exists_step hT hh hDK hD hrK hr hE
      (reach_of_dense hT (hK.model.trans hDK) hD hr hE fun r hr _ ↦ hden r hr)
    exact (h1 r' E (pair_mem_pairs.mpr ⟨hD _ hr'D, hr'K, hE⟩) (fusLe_pair.mpr
      ⟨hrr, fun _ h ↦ h, hf⟩) (fstOf_pair.symm ▸ hr'D)).elim

end TopologyByExample.Forcing.SealingTree
