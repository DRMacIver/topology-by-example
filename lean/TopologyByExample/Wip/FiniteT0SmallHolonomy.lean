/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SmallCircles
public import TopologyByExample.Wip.AsphericalUnionCode
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Detecting the marked Seifert loop on eight sheets

The certificate assigns permutations of eight sheets to comparable pairs.
The permutations come from a projective action over the field of seven elements.
We check the triangle identities directly, so the construction of that action
is immaterial. Transport around the marked circle moves a sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders

open CategoryTheory AsphericalUnion EdgePath Pi1Cert.Examples DoubleCylinder

namespace Sheets

/-- Packed permutations and their inverses. -/
def pairs : List (ℕ × ℕ) :=
  [(16434824, 16434824), (11278834, 4701221), (1549030, 10687775), (9768563, 6779220),
    (12388761, 13349700), (9425584, 10910872), (6779220, 9768563), (1977451, 13422871),
    (5288318, 2189803), (13422871, 1977451), (3832514, 10081337), (4701221, 11278834), (7347095,
    650853), (10081337, 3832514), (2324133, 9705150), (571823, 571823), (650853, 7347095),
    (7537789, 3436244), (13349700, 12388761), (10985779, 10985779), (14804300, 15796942),
    (12934684, 8258418), (8625386, 11334694)]

/-- Each byte indexes the transport along one comparable pair. -/
def labels : List ℕ :=
  [0,
    (26959946667150639794667015087019630673637144422540572481103610249216 <<< 240) +
      (5708991451404150415451485325782807153867751936 <<< 480),
    (8059798628236498189968139730433120622021828381893782359244800 <<< 240) +
      (45806081474219208815462713524485803180487081984 <<< 480),
    (315936875005674927393527277475200706870704879378562453939442155520 <<< 240) +
      (17127843440647971898646173053053581426685902848 <<< 480),
    (89722703742406041466717810604291663632105137557895449407218212115844096 <<< 240) +
      (80193745170128875536347033385118109495384473600 <<< 480),
    (392318858467376538510560678474712294884195195824533143552 <<< 0) +
      (124258397891282552792694328219408998852694274707932852004823089186603008 <<< 240) +
      (5732075866924853661798632574255753499584299264 <<< 480),
    (928455029464035206174343168 <<< 0) +
      (89723018456400901218042389912126087374567955762776020679665061101305856 <<< 240) +
      (5708994870178697554845827575822794229734506509 <<< 480),
    (131133180589020711961260361383263502205763011478193452495606241797603328 <<< 0) +
      (377445031889610357210381598129514347493619205520945652225954275131392 <<< 240) +
      (80194706127590176962451518567175691218062414848 <<< 480),
    (421249166674228746791672110734681729275580381602196445017243910144 <<< 0) +
      (315936900114078501640477138394168989787350950721749576061328293888 <<< 240) +
      (45671928553884339234276255895326151091837272064 <<< 480),
    (593118826677314078475829686220614412187626382191057879626088351531008 <<< 0) +
      (378913638279267350985569521301945887429527362609712861893375303876608 <<< 240) +
      (80195316265837037116778961364737446725080323342 <<< 480),
    (8034690221294951377709810461705814250551054254294239075631104 <<< 240) +
      (350831120396899608684700850840405981265920 <<< 480),
    (8034690221294951377709810461705813012611014968913964176506880 <<< 240) +
      (133806853167853597471312514888720444469280768 <<< 480),
    (25108406941546723055343157692830665664409421777856138051584 <<< 240) +
      (45671928553884196623574058757621324627746750464 <<< 480),
    (89722702508277329236669364229249301716882860859834398072192573624025088 <<< 240) +
      (4099354716049712481546755240580658233344 <<< 480),
    0,
    0,
    0,
    (315936875005671560093754083051011499780781322718351573235445792768 <<< 240) +
      (17126972312471519206534403154065568214435233792 <<< 480),
    (315936875005671560093754083051011296956685286201647333762932932608 <<< 240) +
      (5316912616974635012286854818963652608 <<< 480),
    (3367299772410400323541289854578316077287268579016704 <<< 240) +
      (871122859540708972106407372784971129290752 <<< 480),
    (26959946667150639794667015087019630673637144422540572481103610249216 <<< 240) +
      (5708990770823839524542628887619325614255767552 <<< 480),
    (26959946667150639794667015087019630673637144422540572481103610249216 <<< 240) +
      (5708991451388573524875880842897215664880091648 <<< 480),
    (5708990770839416573265073389212247221606547456 <<< 480),
    (89722703742405747227556357825828217862184857677684855984663668371488768 <<< 240) +
      (261352824351668106103678003546364441657344 <<< 480),
    (294239143846250664888253339826423342746835566596420796416 <<< 240) +
      (80193479749867100155313602441510046040103845888 <<< 480),
    (315936875005671560093754083051011296956685286201647333762932932608 <<< 240) +
      (141976876897023590116885286158336 <<< 480),
    (377439253340403196269184461879079632060132881278822812646909795106816 <<< 240) +
      (80193479733988812977314786745872526061495910400 <<< 480),
    (124231434242230148173825605520986458144119961499066957992925436028387328 <<< 240) +
      (5708990770823839603462515317881933872056238080 <<< 480),
    (11248566309830469948441705481406582435648016352715421037625344 <<< 240) +
      (4099339280981571082724713397753600802829 <<< 480),
    (3702385253979074049974344750254061072603136961377097310961401856 <<< 240) +
      (784350902483514113259042544163790841184512 <<< 480),
    0,
    (784010573385842219819615095522793959194624 <<< 240) +
      (17126972312471518572699431633393941636592959488 <<< 480),
    (5708990770823839524233143877797980545530986496 <<< 480),
    0,
    (5316911983139663491615228241121378304 <<< 240) +
      (45672276997711011681420981761604106517273903104 <<< 480),
    0,
    (13292482781945195245742310075316305920 <<< 240) +
      (17127843440647971898636501646496655597195231232 <<< 480),
    (680580310890908856438163481539611984384 <<< 480),
    (1234128417990904531616488223775808159480618548382536383021973504 <<< 240) +
      (79926136211795771950773289262471969246860673024 <<< 480),
    (89202980794122493804082912375973720923045888 <<< 240) +
      (134152925651822762980300000127587057605279744 <<< 480),
    (2381976568446569244243622252022377480192 <<< 480),
    0,
    0,
    (5708990770823839682689468906326655732618887168 <<< 480),
    0,
    (5708990770823839524233143877797980545530986496 <<< 480),
    0,
    (45671928548567284640434395266006096386625372160 <<< 480),
    0,
    0,
    0,
    (350831120295487555830739220262153026011136 <<< 480),
    0,
    (17126972312471518572699431633393941636592959488 <<< 480),
    (5708990770823839524233143877797980545530986496 <<< 480),
    (680564733841876926926749214863536422912 <<< 480),
    0,
    (133804471191183738854050012914348685734707200 <<< 480),
    0,
    (5316912616964963605729928989472980992 <<< 480),
    (5316911983139663491615228241121378304 <<< 480),
    0,
    (871122859540708972106407369688746385473536 <<< 480),
    (15576890575604482885591488987660288 <<< 480),
    0,
    0,
    (309485009821345068724781056 <<< 480),
    (15577049031929511414266676075560960 <<< 480),
    (101412052853961630578252955254784 <<< 480),
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0,
    0]

/-- Three bits per image. -/
def image (n : ℕ) (i : Fin 8) : Fin 8 :=
  ⟨(n >>> (3 * i.val)) % 8, Nat.mod_lt _ (by decide)⟩

/-- Decode a pair of mutually inverse tables. -/
def decode (p : ℕ × ℕ) : Equiv.Perm (Fin 8) :=
  if h : (∀ i, image p.2 (image p.1 i) = i) ∧ (∀ i, image p.1 (image p.2 i) = i) then
    ⟨image p.1, image p.2, h.1, h.2⟩
  else 1

/-- Transport table for the order. -/
def lab := packedLabel (pairs.map decode) labels 8

theorem flat : IsCocycle (codeLabel sphere lab) :=
  isCocycle_of_cocycleCheck (by decide +kernel)

noncomputable section

private def around (x y a b : sphere.Space)
    (hxb : x ≤ b) (hyb : y ≤ b) (hya : y ≤ a) (hxa : x ≤ a) :
    FundamentalGroup sphere.Space x :=
  End.of (chartArrow x le_rfl hxb ≫ chartArrow y hyb le_rfl ≫
    chartArrow y le_rfl hya ≫ chartArrow x hxa le_rfl)

private theorem eps_lab (x y : sphere.Space) :
    eps (codeLabel sphere lab) x y = if x < y then lab x.val y.val else 1 := by
  by_cases h : x < y <;> simp [eps, h, codeLabel]

private abbrev z : circle4Code.Space := ⟨0, by decide⟩
private abbrev v : circle4Code.Space := ⟨1, by decide⟩
private abbrev a : circle4Code.Space := ⟨2, by decide⟩
private abbrev b : circle4Code.Space := ⟨3, by decide⟩

private def square : FundamentalGroup circle4Code.Space z :=
  End.of (chartArrow z le_rfl (show z ≤ b by decide) ≫
    chartArrow v (show v ≤ b by decide) le_rfl ≫
    chartArrow v le_rfl (show v ≤ a by decide) ≫ chartArrow z (show z ≤ a by decide) le_rfl)

private theorem map_arrow (i : circle4Code.Space) {x y : circle4Code.Space}
    (hx : i ≤ x) (hy : i ≤ y) :
    (FundamentalGroupoid.map (continuousMap sphereCircle)).map (chartArrow i hx hy) =
      chartArrow (sphereCircle i) (sphereCircle.monotone hx) (sphereCircle.monotone hy) := by
  have h : Set.range ((chartPath i hx hy).map (continuousMap sphereCircle).continuous) ⊆
      Set.Ici (sphereCircle i) := by
    rintro _ ⟨t, rfl⟩
    exact sphereCircle.monotone (range_chartPath_subset i hx hy ⟨t, rfl⟩)
  exact fromPath_eq_chartArrow _ _ h

private def other : FundamentalGroup sphere.Space (sphereCircle z) :=
  around (sphereCircle z) (sphereCircle v) (sphereCircle a) ⟨75, by decide⟩
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

private theorem unequal :
    let p : FundamentalGroup sphere.Space (sphereCircle z) :=
      FundamentalGroup.map (continuousMap sphereCircle) z square
    p * other ≠ other * p := by
  let ρ := loopHom (holonomy flat) (sphereCircle z)
  intro p h
  have eq := congrArg ρ h
  rw [map_mul, map_mul] at eq
  have hp : p = around (sphereCircle z) (sphereCircle v) (sphereCircle a) (sphereCircle b)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) := by
    apply End.ext
    change (FundamentalGroupoid.map (continuousMap sphereCircle)).map square.asHom = _
    simp only [square, Functor.map_comp, map_arrow]
    rfl
  rw [hp] at eq
  simp only [ρ, loopHom_apply, other, around, Functor.map_comp, SingleObj.comp_as_mul,
    holonomy_map_chartArrow, eps_lab] at eq
  exact absurd eq (by decide +kernel)

theorem detected : ∃ (x : circle4Code.Space) (u : FundamentalGroup circle4Code.Space x),
    FundamentalGroup.map (continuousMap sphereCircle) x u ≠ 1 := by
  refine ⟨z, square, fun h ↦ unequal ?_⟩
  rw [h]
  exact (one_mul other).trans (mul_one other).symm

theorem nonabelian : ¬ AbelianFundamentalGroupSpace sphere.Space :=
  fun h ↦ unequal (h.out _ _ _)

theorem joined_nonabelian : ¬ AbelianFundamentalGroupSpace Joined := by
  let i : sphere.Space →o Joined := ⟨left, fun _ _ h ↦ h⟩
  let p := retractLeft sphereCircle bundleCircle projectCircle split
  intro h
  apply nonabelian
  constructor
  intro x u v
  apply injective_of_split (continuousMap i) (continuousMap p) (ContinuousMap.ext fun _ ↦ rfl) x
  rw [map_mul, map_mul]
  exact h.out _ _ _

theorem aspherical_of_cores (hs : AsphericalSpace sphere.Space)
    (hb : AsphericalSpace bundle.Space) : AsphericalSpace Joined := by
  obtain ⟨x, u, hu⟩ := detected
  exact joined_aspherical hs hb x u hu

assert_standard_axioms joined_nonabelian
assert_standard_axioms aspherical_of_cores

end

end Sheets

end TopologyByExample.FinitePoset.SmallOrders
